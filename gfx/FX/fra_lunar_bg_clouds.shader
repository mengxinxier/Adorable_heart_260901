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
		// Smooth organic cloud density helper (4-octave domain-warped billow waves)
		float LunarCloudFbm( float2 p, float t )
		{
			float wx = sin( p.y * 2.1f + t * 0.45f ) * 0.55f + cos( p.x * 1.4f - t * 0.30f ) * 0.35f;
			float wy = cos( p.x * 1.9f - t * 0.38f ) * 0.40f + sin( p.y * 2.6f + t * 0.25f ) * 0.25f;
			float2 q = p + float2( wx, wy );

			float n = 0.0f;
			n += 0.46f * ( 0.5f + 0.5f * sin( q.x * 1.65f + sin( q.y * 2.2f ) * 0.9f ) );
			n += 0.28f * ( 0.5f + 0.5f * cos( q.x * 3.10f - q.y * 2.40f + 1.3f ) );
			n += 0.16f * ( 0.5f + 0.5f * sin( q.x * 5.75f + q.y * 4.30f - t * 0.55f ) );
			n += 0.10f * ( 0.5f + 0.5f * cos( q.x * 9.20f - q.y * 6.80f + t * 0.40f ) );
			return n;
		}

		float4 main( VS_OUTPUT v ) : PDX_COLOR
		{
			float2 uv = v.vTexCoord;
			float4 c = tex2D( MapTexture, uv );

			// Protect ornate silver-gold outer frame & 4 corner crescents strictly
			float borderX = smoothstep( 0.032f, 0.068f, uv.x ) * smoothstep( 0.968f, 0.932f, uv.x );
			float borderY = smoothstep( 0.075f, 0.145f, uv.y ) * smoothstep( 0.925f, 0.845f, uv.y );
			float2 cDist = min( uv, float2( 1.0f, 1.0f ) - uv );
			float cornerSafe = smoothstep( 0.075f, 0.145f, length( cDist * float2( 2.717f, 1.0f ) ) );
			float interior = borderX * borderY * cornerSafe;

			// Aspect-corrected sky coordinates (panel is 500x184 -> 2.717 : 1)
			float2 sky = float2( uv.x * 2.717f, uv.y );

			// Layer 1: Far, serene high-altitude lunar mist wisps drifting gently rightward
			float2 pFar = float2( sky.x * 1.55f - Time * 0.16f, sky.y * 2.35f + 0.4f );
			float farCloud = smoothstep( 0.46f, 0.78f, LunarCloudFbm( pFar, Time * 0.55f ) );
			float farVert = smoothstep( 0.05f, 0.45f, uv.y ) * smoothstep( 0.95f, 0.55f, uv.y );

			// Layer 2: Nearer billowing night cloud bank flowing along the lower & mid horizon
			float2 pNear = float2( sky.x * 2.15f - Time * 0.30f, sky.y * 3.10f + 2.1f );
			float nearRaw = LunarCloudFbm( pNear, Time * 0.85f );
			float nearCloud = smoothstep( 0.42f, 0.76f, nearRaw );
			float nearRim   = smoothstep( 0.62f, 0.82f, nearRaw );
			float lowerBank = smoothstep( 0.22f, 0.78f, uv.y );

			// Subtle moonlit illumination falloff radiating from the left moon disc (u~0.166, v~0.50)
			float moonDist = length( ( uv - float2( 0.166f, 0.50f ) ) * float2( 2.717f, 1.0f ) );
			float moonGlow = 0.65f + 0.55f * exp( -moonDist * 1.15f );

			// Subtle moonlight water-mist breathing over existing painted clouds
			float paintFlow = 0.90f + 0.14f * sin( sky.x * 3.2f - Time * 0.75f + uv.y * 2.5f );
			c.rgb *= lerp( 1.0f, paintFlow, interior * lowerBank * 0.75f );

			// Composite silk-smooth drifting lunar clouds (keeps text ultra crisp & legible)
			float3 farCol  = float3( 0.34f, 0.50f, 0.78f ) * moonGlow;
			float3 nearCol = lerp( float3( 0.30f, 0.46f, 0.74f ), float3( 0.64f, 0.80f, 0.98f ), nearRim ) * moonGlow;

			c.rgb += farCol  * ( farCloud  * farVert   * 0.16f ) * interior * c.a;
			c.rgb += nearCol * ( nearCloud * lowerBank * 0.24f ) * interior * c.a;

			// Soft slow-twinkling high-sky starlight dust in upper clear patches
			float starGrid = sin( sky.x * 37.0f + 1.1f ) * sin( sky.y * 41.0f + 2.3f ) * cos( sky.x * 23.0f - sky.y * 29.0f );
			float starMask = smoothstep( 0.86f, 0.98f, starGrid ) * smoothstep( 0.62f, 0.14f, uv.y ) * ( 1.0f - nearCloud * 0.7f );
			float twinkle  = 0.45f + 0.55f * sin( Time * 1.65f + sky.x * 19.0f + sky.y * 13.0f );
			c.rgb += float3( 0.72f, 0.84f, 1.00f ) * starMask * twinkle * 0.38f * interior * c.a;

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
