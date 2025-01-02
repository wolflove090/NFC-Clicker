Shader "Unlit/UnderwaterEffect"
{
    Properties
    {
        _MainTex ("Main Texture", 2D) = "white" {} // メインテクスチャ
        _DistortionStrength ("Distortion Strength", Float) = 0.1 // 歪みの強さ
        _ColorTint ("Color Tint", Color) = (0.0, 0.5, 0.8, 1.0) // 色の調整
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" "Queue"="Overlay" }
        Pass
        {
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            #include "UnityCG.cginc"

            sampler2D _MainTex;
            float _DistortionStrength;
            float4 _ColorTint;

            struct appdata_t
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct v2f
            {
                float2 uv : TEXCOORD0;
                float4 vertex : SV_POSITION;
            };

            v2f vert (appdata_t v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                o.uv = v.uv;
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                // UV座標に歪みを加える
                float2 distortedUV = i.uv + (sin(i.uv.yx * 20.0) * _DistortionStrength);

                // メインテクスチャの色を取得
                fixed4 texColor = tex2D(_MainTex, distortedUV);

                // 色を調整
                texColor.rgb *= _ColorTint.rgb;

                return texColor;
            }
            ENDHLSL
        }
    }
}
