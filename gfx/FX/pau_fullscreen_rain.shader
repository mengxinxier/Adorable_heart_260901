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
			AddressV = "Wrap"
		}
	}
}

VertexStruct VS_OUTPUT
{
	float4 vPosition : PDX_POSITION;
	float2 vTexCoord : TEXCOORD0;
	float2 vWeather : TEXCOORD1;
};

VertexShader =
{
	MainCode VertexShader
	[[
		VS_OUTPUT main( const VS_INPUT v )
		{
			VS_OUTPUT Out;
			Out.vPosition = mul( WorldViewProjectionMatrix, float4( v.vPosition.xyz, 1.0f ) );
			Out.vTexCoord = v.vTexCoord;
			//真实海风微摆倾角
			float windSlant = 0.19f + 0.036f * sin( Time * 0.45f ) + 0.015f * cos( Time * 1.05f );
			float ltCycle = frac( Time * 0.082f );
			float ltPulse = saturate( 1.0f - abs( ltCycle - 0.84f ) * 55.0f );
			ltPulse = ltPulse * ltPulse + 0.55f * saturate( 1.0f - abs( ltCycle - 0.865f ) * 75.0f );
			Out.vWeather = float2( windSlant, ltPulse );
			return Out;
		}
	]]
}

PixelShader =
{
	MainCode PixelShader
	[[
		float hash21( float2 p )
		{
			p = frac( p * float2( 123.34f, 456.21f ) );
			p += dot( p, p + 45.32f );
			return frac( p.x * p.y );
		}

		//单层景深快门雨丝
		float rainLayer( float2 uv, float cols, float rows, float speed, float invW, float windSlant, float densityThr, float seed )
		{
			float2 g = float2( ( uv.x * 1.7778f + uv.y * windSlant ) * cols, uv.y * rows );
			float colId = floor( g.x );
			float hCol = hash21( float2( colId, seed ) );

			float yFlow = g.y - Time * speed * ( 0.80f + 0.40f * hCol ) + hCol * 19.3f;
			float rowId = floor( yFlow );
			float hCell = hash21( float2( colId + seed * 7.3f, rowId ) );
			float hOff = frac( hCell * 17.31f );

			float active = step( densityThr, hCell );

			float xCenter = 0.14f + 0.72f * hOff;
			float dx = abs( frac( g.x ) - xCenter );
			float fy = frac( yFlow );

			float head = 0.78f + 0.18f * frac( hCell * 9.7f );
			float dropLen = 0.30f + 0.44f * frac( hCell * 29.1f );
			float tail = head - dropLen;

			float tTail = saturate( ( fy - tail ) / max( head - 0.05f - tail, 0.05f ) );
			float tHead = saturate( ( head + 0.03f - fy ) * 16.0f );
			float vBody = tTail * tTail * tHead;
			float headDot = saturate( 1.0f - abs( fy - ( head - 0.03f ) ) * 18.0f );

			float hMask = saturate( 1.0f - dx * invW / ( 0.72f + 0.42f * ( 1.0f - fy ) ) );
			hMask *= hMask;

			return active * hMask * ( vBody + vBody * headDot * 0.60f ) * ( 0.46f + 0.54f * hOff );
		}

		//外缘克制玻璃微水珠
		float edgeDroplets( float2 uv )
		{
			float2 cDist = abs( uv - 0.5f ) * 2.0f;
			float edge = saturate( ( max( cDist.x, cDist.y ) - 0.60f ) * 2.8f );
			if ( edge <= 0.0f ) return 0.0f;

			float2 grid = float2( uv.x * 1.7778f * 11.5f, uv.y * 6.5f );
			float2 id = floor( grid );
			float2 f = frac( grid ) - 0.5f;

			float h1 = hash21( id + 13.7f );
			float h2 = frac( h1 * 37.13f );
			if ( h1 < 0.68f ) return 0.0f;

			float slideT = frac( Time * ( 0.035f + 0.030f * h2 ) + h1 );
			float dropY = -0.34f + slideT * 0.68f;
			float dropX = ( h2 - 0.5f ) * 0.52f;

			float2 d = float2( ( f.x - dropX ) * 1.28f, f.y - dropY );
			float r = length( d );
			float rad = 0.036f + 0.026f * frac( h1 * 11.9f );

			float body = saturate( ( rad - r ) / ( rad * 0.45f ) );
			float spec = saturate( ( rad * 0.48f - length( d + float2( 0.006f, -0.012f ) ) ) / ( rad * 0.36f ) );
			float trail = saturate( ( rad * 0.34f - abs( f.x - dropX ) ) / ( rad * 0.24f ) )
			            * saturate( ( f.y - ( dropY - 0.24f ) ) * 4.2f )
			            * step( f.y, dropY ) * 0.18f;

			float life = saturate( min( slideT, 1.0f - slideT ) * 4.5f );
			return edge * life * saturate( body * 0.22f + spec * 0.62f + trail );
		}

		float4 main( VS_OUTPUT v ) : PDX_COLOR
		{
			float2 uv = v.vTexCoord;
			//保留极微贴图锚定兼容DX9
			float texAnchor = tex2D( MapTexture, uv * 0.05f ).a * 0.0001f;

			float windSlant = v.vWeather.x;

			//三层景深倾盆雨幕
			float farRain  = rainLayer( uv, 96.0f, 9.0f,  4.0f, 14.5f, windSlant * 0.86f, 0.32f, 1.3f );
			float midRain  = rainLayer( uv, 52.0f, 5.2f,  6.4f, 16.5f, windSlant,         0.42f, 4.7f );
			float nearRain = rainLayer( uv, 24.0f, 3.1f,  9.6f, 17.5f, windSlant * 1.14f, 0.60f, 9.1f );

			//阵风斜吹流动雨雾
			float gw1 = 0.5f + 0.5f * sin( ( uv.x * 3.8f + uv.y * 0.75f ) - Time * 0.95f );
			float gw2 = 0.5f + 0.5f * cos( ( uv.x * 6.4f + uv.y * 1.20f ) - Time * 1.45f + 1.7f );
			float rainSheet = gw1 * gw2;

			//远空阴云偶发隐雷微映
			float flash = v.vWeather.y * saturate( 1.0f - uv.y * 1.6f );

			//外缘风暴暗角与空气雨雾
			float2 dc = ( uv - 0.5f ) * float2( 1.0f, 1.12f );
			float vig = saturate( ( length( dc ) - 0.34f ) * 2.15f );
			vig = vig * vig * ( 3.0f - 2.0f * vig );
			float mistAlpha = vig * 0.16f + 0.026f + rainSheet * ( 0.020f + vig * 0.030f );

			float drops = edgeDroplets( uv );

			float gustBoost = 0.85f + 0.34f * rainSheet;
			float rainVis = saturate( ( farRain * 0.28f + midRain * 0.48f + nearRain * 0.60f ) * gustBoost );

			float3 mistCol = float3( 0.13f, 0.18f, 0.24f ) + float3( 0.26f, 0.33f, 0.42f ) * ( rainSheet * 0.22f + flash * 0.34f );
			float3 rainCol = float3( 0.76f, 0.84f, 0.92f ) + float3( 0.18f, 0.20f, 0.22f ) * ( nearRain * 0.45f + flash * 0.55f );
			float3 dropCol = float3( 0.84f, 0.90f, 0.96f );

			float totalAlpha = saturate( mistAlpha + rainVis * 0.50f + drops * 0.44f + flash * 0.042f + texAnchor );
			float3 finalRgb = mistCol * mistAlpha
			                + rainCol * ( rainVis * 0.56f )
			                + dropCol * ( drops * 0.48f )
			                + float3( 0.78f, 0.85f, 0.96f ) * ( flash * 0.042f );
			finalRgb = finalRgb / max( totalAlpha, 0.001f );

			return float4( saturate( finalRgb ), totalAlpha ) * Color;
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
