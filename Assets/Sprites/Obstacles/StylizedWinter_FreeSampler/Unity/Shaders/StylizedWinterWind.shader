// Stylized Winter Pack - foliage wind shader for the Universal Render Pipeline (URP).
// Uses the palette texture and the wind mask stored in vertex colour R
// (0 = trunk base, 1 = leaf tips). Make a material with this shader, set the
// Palette to WinterPalette.png, and use it on pines, frozen tree, bushes, grass and reeds.
Shader "StylizedWinter/Foliage Wind (URP)"
{
    Properties
    {
        _BaseMap ("Palette", 2D) = "white" {}
        _WindStrength ("Wind Strength", Range(0, 1)) = 0.12
        _WindSpeed ("Wind Speed", Range(0, 5)) = 1.4
        _WindDirection ("Wind Direction (XZ)", Vector) = (1, 0, 0.3, 0)
    }
    SubShader
    {
        PackageRequirements { "com.unity.render-pipelines.universal" }
        Tags { "RenderType" = "Opaque" "RenderPipeline" = "UniversalPipeline" "Queue" = "Geometry" }

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        CBUFFER_START(UnityPerMaterial)
            float4 _BaseMap_ST;
            float _WindStrength;
            float _WindSpeed;
            float4 _WindDirection;
        CBUFFER_END
        TEXTURE2D(_BaseMap);
        SAMPLER(sampler_BaseMap);

        float3 WindOffset(float3 positionWS, float mask)
        {
            float t = _Time.y * _WindSpeed + positionWS.x * 0.35 + positionWS.z * 0.25;
            float sway = (sin(t) + 0.5 * sin(t * 2.3)) * _WindStrength * mask;
            float2 dir = normalize(_WindDirection.xz + 1e-5);
            return float3(dir.x, 0, dir.y) * sway;
        }
        ENDHLSL

        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
            #pragma multi_compile_fragment _ _SHADOWS_SOFT
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            struct Attributes
            {
                float4 positionOS : POSITION;
                float3 normalOS : NORMAL;
                float2 uv : TEXCOORD0;
                float4 color : COLOR;
            };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                float3 normalWS : TEXCOORD1;
                float3 positionWS : TEXCOORD2;
                float fog : TEXCOORD3;
            };

            Varyings vert(Attributes IN)
            {
                Varyings o;
                float3 ws = TransformObjectToWorld(IN.positionOS.xyz);
                ws += WindOffset(ws, IN.color.r);
                o.positionWS = ws;
                o.positionCS = TransformWorldToHClip(ws);
                o.normalWS = TransformObjectToWorldNormal(IN.normalOS);
                o.uv = TRANSFORM_TEX(IN.uv, _BaseMap);
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                half3 albedo = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, i.uv).rgb;
                Light light = GetMainLight(TransformWorldToShadowCoord(i.positionWS));
                float3 n = normalize(i.normalWS);
                half ndl = saturate(dot(n, light.direction));
                half3 lit = SampleSH(n) + light.color * ndl * light.shadowAttenuation * light.distanceAttenuation;
                return half4(MixFog(albedo * lit, i.fog), 1);
            }
            ENDHLSL
        }

        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode" = "ShadowCaster" }
            ColorMask 0
            HLSLPROGRAM
            #pragma vertex vertShadow
            #pragma fragment fragShadow
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            float3 _LightDirection;
            struct AttributesShadow
            {
                float4 positionOS : POSITION;
                float3 normalOS : NORMAL;
                float4 color : COLOR;
            };

            float4 vertShadow(AttributesShadow IN) : SV_POSITION
            {
                float3 ws = TransformObjectToWorld(IN.positionOS.xyz);
                ws += WindOffset(ws, IN.color.r);
                float3 nws = TransformObjectToWorldNormal(IN.normalOS);
                float4 cs = TransformWorldToHClip(ApplyShadowBias(ws, nws, _LightDirection));
                #if UNITY_REVERSED_Z
                    cs.z = min(cs.z, UNITY_NEAR_CLIP_VALUE);
                #else
                    cs.z = max(cs.z, UNITY_NEAR_CLIP_VALUE);
                #endif
                return cs;
            }
            half4 fragShadow() : SV_Target { return 0; }
            ENDHLSL
        }

        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode" = "DepthOnly" }
            ColorMask R
            HLSLPROGRAM
            #pragma vertex vertDepth
            #pragma fragment fragDepth
            struct AttributesDepth
            {
                float4 positionOS : POSITION;
                float4 color : COLOR;
            };
            float4 vertDepth(AttributesDepth IN) : SV_POSITION
            {
                float3 ws = TransformObjectToWorld(IN.positionOS.xyz);
                ws += WindOffset(ws, IN.color.r);
                return TransformWorldToHClip(ws);
            }
            half fragDepth() : SV_Target { return 0; }
            ENDHLSL
        }
    }
}
