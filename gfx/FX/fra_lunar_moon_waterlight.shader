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
			AddressU = "Clamp"
			AddressV = "Clamp"
		}
	}
}

VertexStruct VS_OUTPUT
{
	float4 vPosition : PDX_POSITION;
	float2 vTexCoord : TEXCOORD0;
	float2 vLocalUV  : TEXCOORD1;
	float  vPurity   : TEXCOORD2;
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
			// Recover normalized [0, 1] local UV inside the active frame of the 41-frame horizontal strip
			Out.vLocalUV = float2( saturate( v.vTexCoord.x * 41.0f ), v.vTexCoord.y );
			// Offset.x is (frame-1)/41; normalize to [0, 1] purity scalar
			Out.vPurity = saturate( Offset.x * 1.025f );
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
			float4 c = tex2D( MapTexture, v.vTexCoord );
			float2 d = v.vLocalUV - float2( 0.5f, 0.5f );
			float r = length( d );

			// Bidirectional gentle water-like moonlight ripples (clearly visible even at 100% full moon)
			float breath = 0.5f + 0.5f * sin( Time * 1.15f );
			float warp = sin( d.y * 8.5f + Time * 0.95f ) * 0.65f + cos( d.x * 7.0f - Time * 0.72f ) * 0.45f;
			float rippleA = sin( d.x * 11.0f - d.y * 6.5f - Time * 1.55f + warp );
			float rippleB = cos( d.x * 6.8f + d.y * 9.5f - Time * 1.05f - warp * 0.5f );
			float rippleC = sin( r * 16.0f - Time * 1.85f );
			float wave = 0.5f + 0.27f * rippleA + 0.16f * rippleB + 0.07f * rippleC; // [0..1]

			float lum = dot( c.rgb, float3( 0.299f, 0.587f, 0.114f ) );
			float litMask = smoothstep( 0.18f, 0.55f, lum );
			float discFade = smoothstep( 0.52f, 0.34f, r );
			float mask = litMask * discFade;

			// Wave troughs dip softly into serene moonlit aqua-silver; crests lift to luminous pearl
			float3 troughTint = float3( 0.78f, 0.87f, 1.02f );
			float3 crestTint  = lerp( float3( 0.98f, 1.04f, 1.12f ), float3( 1.08f, 1.06f, 0.98f ), smoothstep( 0.48f, 1.0f, v.vPurity ) );
			float3 waterMod   = lerp( troughTint, crestTint, wave );
			float  lumaGain   = lerp( 0.84f, 1.07f, wave ) * ( 0.95f + 0.07f * breath );

			c.rgb = lerp( c.rgb, c.rgb * waterMod * lumaGain, 0.82f * mask );
			float crestSpec = pow( saturate( wave ), 3.0f );
			c.rgb += float3( 0.12f, 0.17f, 0.24f ) * crestSpec * mask * c.a;

			c *= Color;
			return c;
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
