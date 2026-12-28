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
			MipFilter = "Linear"
			AddressU = "Clamp"
			AddressV = "Clamp"
		}
	}
}

VertexStruct VS_OUTPUT
{
	float4 vPosition : PDX_POSITION;
	float2 vTexCoord : TEXCOORD0;
	float2 vLightDir : TEXCOORD1;
	float2 vRotatedUV : TEXCOORD2;
	float2 vPhase : TEXCOORD3;
};

VertexShader =
{
	MainCode VertexShader
	[[
		VS_OUTPUT main( const VS_INPUT v )
		{
			VS_OUTPUT Out;
			Out.vPosition = mul( WorldViewProjectionMatrix, float4( v.vPosition.xyz, 1.0f ) );
			Out.vTexCoord = v.vTexCoord + Offset;
			Out.vLightDir = float2( cos( -Time * 0.72f + 1.2f ), sin( -Time * 0.72f + 1.2f ) );
			float2 centered = Out.vTexCoord - 0.5f;
			float angle = -Time * 0.145f;
			float c = cos( angle );
			float s = sin( angle );
			Out.vRotatedUV = float2( centered.x * c - centered.y * s, centered.x * s + centered.y * c ) + 0.5f;
			Out.vPhase = float2( sin( Time * 2.1f ), cos( Time * 2.1f ) );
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
			float2 centered = v.vTexCoord - 0.5f;
			float r = length( centered );
			if ( r > 0.492f )
				return float4( 0.0f, 0.0f, 0.0f, 0.0f );

			float4 tex = tex2D( MapTexture, v.vRotatedUV );

			// Twinkling starlight pulse along constellation track
			float2 dir = centered / max( r, 0.001f );
			// sin(phase + 4*angle) via two double-angle steps, no per-pixel atan2.
			float2 d2 = float2( dir.x * dir.x - dir.y * dir.y, 2.0f * dir.x * dir.y );
			float2 d4 = float2( d2.x * d2.x - d2.y * d2.y, 2.0f * d2.x * d2.y );
			float pulse = 0.88f + 0.22f * dot( v.vPhase, d4 );
			float sweep = pow( saturate( dot( dir, v.vLightDir ) ), 12.0f );
			tex.rgb = tex.rgb * pulse + float3( 0.14f, 0.24f, 0.34f ) * sweep * tex.a;

			tex *= Color;
			return tex;
		}
	]]
}

BlendState BlendState
{
	BlendEnable = yes
	SourceBlend = "SRC_ALPHA"
	DestBlend = "INV_SRC_ALPHA"
}

Effect Up      { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState" }
Effect Down    { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState" }
Effect Disable { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState" }
Effect Over    { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState" }
