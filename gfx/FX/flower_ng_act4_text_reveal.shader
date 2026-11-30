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
	float4 vAnimData : TEXCOORD1;
};

VertexShader =
{
	MainCode VertexShader
	[[
		static const float NO_OF_FRAMES = 2.0f;

		VS_OUTPUT main( const VS_INPUT v )
		{
			VS_OUTPUT Out;
			float t = saturate( ( Offset.x + AnimationTime / NO_OF_FRAMES ) * ( NO_OF_FRAMES / ( NO_OF_FRAMES - 1.0f ) ) );
			Out.vPosition = mul( WorldViewProjectionMatrix, float4( v.vPosition.xyz, 1.0f ) );
			Out.vTexCoord = v.vTexCoord + Offset;
			Out.vAnimData = float4( v.vTexCoord.x * NO_OF_FRAMES, v.vTexCoord.y, t, Offset.x );
			return Out;
		}
	]]
}

PixelShader =
{
	MainCode PixelShader
	[[
		float pulseEnv( float sec, float center, float width, float amp )
		{
			float wUp = width * 0.28f;
			float wDn = width * 0.72f;
			return smoothstep( center - wUp, center - wUp * 0.12f, sec )
			     * ( 1.0f - smoothstep( center + wDn * 0.18f, center + wDn, sec ) ) * amp;
		}

		float4 main( VS_OUTPUT v ) : PDX_COLOR
		{
			float t = v.vAnimData.z;
			if ( t >= 0.96f )
			{
				return float4( 0.0f, 0.0f, 0.0f, 0.0f );
			}

			float2 uv = v.vAnimData.xy;
			float frameOff = v.vAnimData.w;
			float sec = t * 12.50f;
			float py = uv.y * 840.0f;

			//Bottom button area always uncovered
			float btnClear = 1.0f - smoothstep( 742.0f, 756.0f, py );
			if ( btnClear <= 0.001f )
			{
				return float4( 0.0f, 0.0f, 0.0f, 0.0f );
			}

			//Synchronized act4 background strobe & dark breathing RGB so hidden bands stay invisible
			float edgeLock = smoothstep( 0.02f, 0.07f, uv.x ) * ( 1.0f - smoothstep( 0.93f, 0.98f, uv.x ) )
			               * smoothstep( 0.02f, 0.06f, uv.y ) * ( 1.0f - smoothstep( 0.94f, 0.98f, uv.y ) );

			float f01 = pulseEnv( sec, 0.08f, 0.12f, 0.92f );
			float f02 = pulseEnv( sec, 0.24f, 0.12f, 0.96f );
			float f03 = pulseEnv( sec, 0.92f, 0.14f, 0.82f );
			float f04 = pulseEnv( sec, 1.28f, 0.13f, 0.88f );
			float f05 = pulseEnv( sec, 1.54f, 0.12f, 0.94f );
			float f06 = pulseEnv( sec, 1.74f, 0.11f, 0.98f );
			float f07 = pulseEnv( sec, 1.88f, 0.10f, 1.00f );
			float f08 = pulseEnv( sec, 2.00f, 0.09f, 1.00f );
			float f09 = pulseEnv( sec, 2.10f, 0.15f, 1.00f );
			float f10 = pulseEnv( sec, 2.92f, 0.14f, 0.96f );
			float winGate = 1.0f - smoothstep( 3.09f, 3.20f, sec );
			float gA = max( max( f01, f02 ), max( f03, f04 ) );
			float gB = max( max( f05, f06 ), max( f07, f08 ) );
			float strobe = saturate( max( max( gA, gB ), max( f09, f10 ) ) ) * winGate;

			float tick = floor( sec * 32.0f );
			float jRow = frac( sin( floor( uv.y * 24.0f ) * 157.3f + tick * 43.1f ) * 43758.5f ) * 2.0f - 1.0f;
			float jY = ( frac( sin( tick * 71.9f ) * 19341.7f ) * 2.0f - 1.0f ) * 0.0045f;
			float2 jLoc = clamp( uv + float2( jRow * 0.016f * strobe, jY * strobe ) * edgeLock, 0.002f, 0.998f );

			float ca = 0.0105f * strobe * edgeLock;
			float4 baseCol = tex2D( MapTexture, float2( frameOff + jLoc.x * 0.5f, jLoc.y ) );
			float2 rLoc = clamp( jLoc + float2( ca, -0.002f * strobe ), 0.002f, 0.998f );
			float2 bLoc = clamp( jLoc - float2( ca, 0.002f * strobe ), 0.002f, 0.998f );
			float rCh = tex2D( MapTexture, float2( frameOff + rLoc.x * 0.5f, rLoc.y ) ).r;
			float bCh = tex2D( MapTexture, float2( frameOff + bLoc.x * 0.5f, bLoc.y ) ).b;
			float3 col = float3( rCh, baseCol.g, bCh );

			float2 gLoc = clamp( jLoc + float2( 0.0145f, -0.004f ) * strobe, 0.002f, 0.998f );
			float3 ghostCol = tex2D( MapTexture, float2( frameOff + gLoc.x * 0.5f, gLoc.y ) ).rgb;
			col = lerp( col, ghostCol, 0.30f * strobe * edgeLock );

			float2 sRLoc = clamp( jLoc + float2( 0.0032f, 0.0f ), 0.002f, 0.998f );
			float2 sDLoc = clamp( jLoc + float2( 0.0f, 0.0045f ), 0.002f, 0.998f );
			float3 sR = tex2D( MapTexture, float2( frameOff + sRLoc.x * 0.5f, sRLoc.y ) ).rgb;
			float3 sD = tex2D( MapTexture, float2( frameOff + sDLoc.x * 0.5f, sDLoc.y ) ).rgb;
			float grad = saturate( ( length( baseCol.rgb - sR ) + length( baseCol.rgb - sD ) ) * 3.8f );

			float darkBreath = 0.5f + 0.5f * sin( Time * 0.45f );
			col *= lerp( 0.94f + 0.06f * darkBreath, 1.22f, strobe * edgeLock );
			col += float3( 0.46f, 0.41f, 0.64f ) * grad * strobe * edgeLock;

			//5-stage organic line-by-line mist reveal across all Act 4 text blocks
			float mist = ( sin( uv.x * 19.7f + uv.y * 13.3f ) * 0.5f + sin( uv.x * 31.1f - uv.y * 23.7f ) * 0.5f ) * 0.14f;

			//Block 1 (w1: y 48..144) 0.75s -> 2.00s left-to-right mist reveal
			float p1 = saturate( ( sec - 0.75f - uv.x * 0.35f + mist ) / 0.85f );
			float h1 = 1.0f - ( p1 * p1 * ( 3.0f - 2.0f * p1 ) );

			//Block 2 (w2: y 158..286) 2.10s -> 3.65s top-to-bottom row reveal
			float row2 = saturate( ( py - 150.0f ) / 138.0f );
			float p2 = saturate( ( sec - 2.10f - row2 * 0.70f + mist ) / 0.80f );
			float h2 = 1.0f - ( p2 * p2 * ( 3.0f - 2.0f * p2 ) );

			//Block 3 (w3 audience: y 306..382) 3.90s -> 5.15s center-out dramatic reveal
			float cx3 = abs( uv.x - 0.5f ) * 2.0f;
			float p3 = saturate( ( sec - 3.90f - cx3 * 0.45f + mist * 0.7f ) / 0.75f );
			float h3 = 1.0f - ( p3 * p3 * ( 3.0f - 2.0f * p3 ) );

			//Block 4 (wait: y 408..604) 5.35s -> 7.45s top-to-bottom line-by-line reveal
			float row4 = saturate( ( py - 404.0f ) / 200.0f );
			float p4 = saturate( ( sec - 5.35f - row4 * 1.20f + mist ) / 0.85f );
			float h4 = 1.0f - ( p4 * p4 * ( 3.0f - 2.0f * p4 ) );

			//Block 5 (gold: y 618..736) 7.60s -> 9.55s top-to-bottom finale reveal
			float row5 = saturate( ( py - 614.0f ) / 130.0f );
			float p5 = saturate( ( sec - 7.60f - row5 * 0.95f + mist ) / 0.90f );
			float h5 = 1.0f - ( p5 * p5 * ( 3.0f - 2.0f * p5 ) );

			float b12 = smoothstep( 140.0f, 152.0f, py );
			float b23 = smoothstep( 288.0f, 300.0f, py );
			float b34 = smoothstep( 390.0f, 402.0f, py );
			float b45 = smoothstep( 604.0f, 616.0f, py );

			float hideMask = lerp( h1, h2, b12 );
			hideMask = lerp( hideMask, h3, b23 );
			hideMask = lerp( hideMask, h4, b34 );
			hideMask = lerp( hideMask, h5, b45 );

			float tailZero = 1.0f - smoothstep( 0.90f, 0.96f, t );
			float alpha = saturate( hideMask * btnClear * tailZero ) * baseCol.a;
			return float4( saturate( col ), alpha ) * Color;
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
