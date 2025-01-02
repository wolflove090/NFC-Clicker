using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

public class UnderwaterEffectFeature : ScriptableRendererFeature
{
    class UnderwaterPass : ScriptableRenderPass
    {
        public Material material;
        private RenderTargetIdentifier cameraColorTarget;

        public UnderwaterPass(Material material)
        {
            this.material = material;
        }

        public override void OnCameraSetup(CommandBuffer cmd, ref RenderingData renderingData)
        {
            cameraColorTarget = renderingData.cameraData.renderer.cameraColorTargetHandle;
        }

        public override void Execute(ScriptableRenderContext context, ref RenderingData renderingData)
        {
            if (material == null) return;

            CommandBuffer cmd = CommandBufferPool.Get("UnderwaterEffect");
            cmd.Blit(cameraColorTarget, cameraColorTarget, material);
            context.ExecuteCommandBuffer(cmd);
            CommandBufferPool.Release(cmd);
        }
    }

    public Material material;
    UnderwaterPass pass;

    public override void Create()
    {
        pass = new UnderwaterPass(material)
        {
            renderPassEvent = RenderPassEvent.AfterRendering
        };
    }

    public override void AddRenderPasses(ScriptableRenderer renderer, ref RenderingData renderingData)
    {
        if (material != null)
            renderer.EnqueuePass(pass);
    }
}
