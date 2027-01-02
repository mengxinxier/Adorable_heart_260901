Includes = {
	"buttonstate.fxh"
}

PixelShader =
{
	Samplers =
	{
		MapTexture =
		{
			Index = 0
			MagFilter = "Linear"
			MinFilter = "Linear"
			MipFilter = "None"
			AddressU = "Wrap"
			AddressV = "Clamp"
		}
	}
}

VertexStruct VS_OUTPUT
{
	float4 vPosition : PDX_POSITION;
	float2 vTexCoord : TEXCOORD0;
};

VertexShader =
{
	MainCode VertexShader
	[[
		VS_OUTPUT main( const VS_INPUT v )
		{
			VS_OUTPUT Out = (VS_OUTPUT)0;
			Out.vPosition = mul( WorldViewProjectionMatrix, float4( v.vPosition.xyz, 1.0f ) );
			Out.vTexCoord = v.vTexCoord + Offset;
			return Out;
		}
	]]
}

PixelShader =
{
	MainCode PixelShader
	[[
		float4 main( VS_OUTPUT v ) : PDX_COLOR
		{
			float2 uv = v.vTexCoord;
			float2 centered = uv - float2( 0.5f, 0.5f );
			float r = length( centered );
			// Softly cover moon surface + inner rim + gentle outer halo, fading cleanly to 0 at quad border
			float discMask = smoothstep( 0.50f, 0.38f, r );
			float rimHalo  = smoothstep( 0.50f, 0.41f, r ) * smoothstep( 0.30f, 0.42f, r );

			// Dual counter-drifting liquid moonlight caustic veils (horizontally tileable)
			float2 uvA = float2( uv.x + Time * 0.075f, saturate( uv.y + sin( uv.x * 6.28318f + Time * 1.15f ) * 0.035f ) );
			float2 uvB = float2( uv.x - Time * 0.052f, saturate( uv.y + cos( uv.x * 6.28318f - Time * 0.88f ) * 0.035f ) );
			float4 tA = tex2D( MapTexture, uvA );
			float4 tB = tex2D( MapTexture, uvB );

			// Flowing silk-water interference bands gliding across the disc
			float flow = 0.5f + 0.5f * sin( ( centered.x * 9.5f - centered.y * 7.5f ) - Time * 1.65f + sin( centered.y * 8.0f + Time * 0.95f ) * 0.9f );
			float ringWave = 0.5f + 0.5f * sin( r * 24.0f - Time * 2.20f );
			float breath = 0.72f + 0.28f * sin( Time * 1.10f );

			float causticVal = saturate( tA.a * 0.58f + tB.a * 0.42f );
			float3 rgb = lerp( float3( 0.48f, 0.76f, 1.00f ), float3( 0.84f, 0.94f, 1.00f ), flow );
			float alpha = saturate( ( causticVal * ( 0.26f * flow + 0.14f ) * discMask + 0.34f * rimHalo * ( 0.45f + 0.55f * ringWave ) ) * breath );

			return float4( rgb, alpha ) * Color;
		}
	]]
}

BlendState BlendState
{
	BlendEnable = yes
	SourceBlend = "SRC_ALPHA"
	DestBlend = "ONE"
}

Effect Up      { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState" }
Effect Down    { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState" }
Effect Disable { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState" }
Effect Over    { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState" }
