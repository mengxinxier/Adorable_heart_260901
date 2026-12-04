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
	float4 vUVData   : TEXCOORD0;
	float4 vAnim1    : TEXCOORD1;
	float4 vAnim2    : TEXCOORD2;
	float4 vAnim3    : TEXCOORD3;
	float4 vAnim4    : TEXCOORD4;
};

VertexShader =
{
	MainCode VertexShader
	[[
		static const float NO_OF_FRAMES = 2.0f;
		static const float ART_ASPECT = 1.777778f;

		VS_OUTPUT main( const VS_INPUT v )
		{
			VS_OUTPUT Out;
			float2 localUV = float2( v.vTexCoord.x * NO_OF_FRAMES, v.vTexCoord.y );
			float t = saturate( ( Offset.x + AnimationTime / NO_OF_FRAMES ) * ( NO_OF_FRAMES / ( NO_OF_FRAMES - 1.0f ) ) );
			float2 ex = mul( WorldViewProjectionMatrix, float4( 1.0f, 0.0f, 0.0f, 0.0f ) ).xy;
			float2 ey = mul( WorldViewProjectionMatrix, float4( 0.0f, 1.0f, 0.0f, 0.0f ) ).xy;
			float sx = length( ex );
			float sy = length( ey );
			float scrAspect = clamp( ( sx > 0.00001f ) ? ( sy / sx ) : ART_ASPECT, 1.15f, 3.00f );
			float4 refPos = mul( WorldViewProjectionMatrix, float4( v.vPosition.xyz, 1.0f ) );
			Out.vPosition = float4( ( localUV.x * 2.0f - 1.0f ) * refPos.w, ( 1.0f - localUV.y * 2.0f ) * refPos.w, refPos.z, refPos.w );

			float2 artUV = localUV;
			if ( scrAspect < ART_ASPECT )
			{
				float scaleX = scrAspect / ART_ASPECT;
				artUV.x = ( localUV.x - 0.75f ) * scaleX + 0.75f;
			}
			else
			{
				float scaleY = max( 0.86f, ART_ASPECT / scrAspect );
				artUV.y = ( localUV.y - 0.5f ) * scaleY + 0.5f;
			}

			//4.80s高雅电影慢推与四拍时间轴
			float sec = t * 4.80f;
			float pushU = saturate( ( sec - 0.36f ) / 1.38f );
			float pushEase = pushU * pushU * pushU * ( pushU * ( pushU * 6.0f - 15.0f ) + 10.0f );

			float settle = smoothstep( 1.35f, 2.05f, sec );
			float3 tSin = sin( Time * float3( 0.65f, 1.45f, 1.25f ) );
			float camZoom = lerp( 0.976f, 1.000f, pushEase ) * ( 1.0f + 0.0032f * tSin.x * settle );
			float invZoom = 1.0f / camZoom;

			//仅在3.20s触破底线时留一丝极优雅微颤
			float dJolt = ( sec - 3.20f ) * 8.5f;
			float microJolt = exp( -dJolt * dJolt );
			float dPulse = ( sec - 0.32f ) * 9.0f;
			float initPulse = exp( -dPulse * dPulse );
			float2 shakeOff = float2( sin( sec * 42.0f ) * 0.0014f, cos( sec * 37.0f ) * 0.0011f ) * microJolt;

			float caEnv = initPulse * 0.24f + microJolt * 0.26f;

			//暗殿紫眸凝视柔和退入主画面
			float darkHold = 1.0f - smoothstep( 0.42f, 1.08f, sec );
			float gazeWin = smoothstep( 0.06f, 0.22f, sec ) * ( 1.0f - smoothstep( 0.58f, 1.12f, sec ) );
			float eyeBoost = gazeWin * 1.18f + ( 0.20f + 0.12f * tSin.y ) * settle + microJolt * 0.22f;

			//玉指顺底栏缓缓探出缓动曲线
			float reachU = saturate( ( sec - 0.72f ) / 0.72f );
			float reachProg = reachU * reachU * reachU * ( reachU * ( reachU * 6.0f - 15.0f ) + 10.0f );
			float fingerShiftY = ( 1.0f - reachProg ) * 0.022f + tSin.z * 0.0012f * settle;
			float reachVis = smoothstep( 0.66f, 1.02f, sec );

			//四拍冰丝缓慢路径生长进度
			float4 pBeat12 = smoothstep( float4( 0.32f, 0.84f, 1.40f, 2.00f ), float4( 0.82f, 1.38f, 1.98f, 2.58f ), sec );
			float3 pBeat34 = smoothstep( float3( 2.60f, 3.18f, 3.72f ), float3( 3.16f, 3.70f, 4.55f ), sec );
			float crackProg = pBeat12.x * 0.16f
			                + ( pBeat12.y + pBeat12.z + pBeat12.w ) * 0.14f
			                + ( pBeat34.x + pBeat34.y ) * 0.18f
			                + pBeat34.z * 0.12f;
			float sparkGate = smoothstep( 0.34f, 0.42f, sec ) * ( 1.0f - smoothstep( 4.15f, 4.65f, sec ) );
			float breathAmp = 0.24f + 0.12f * tSin.z;
			float waveTime = Time * 1.15f;

			Out.vUVData = float4( localUV.x, localUV.y, artUV.x, artUV.y );
			Out.vAnim1  = float4( invZoom, shakeOff.x, shakeOff.y, crackProg );
			Out.vAnim2  = float4( caEnv, microJolt, darkHold, eyeBoost );
			Out.vAnim3  = float4( reachProg, reachVis, sparkGate, breathAmp );
			Out.vAnim4  = float4( fingerShiftY, initPulse, settle, waveTime );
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
			float2 screenUV    = v.vUVData.xy;
			float2 artUV       = v.vUVData.zw;

			float invZoom      = v.vAnim1.x;
			float2 shakeOff    = v.vAnim1.yz;
			float crackProg    = v.vAnim1.w;

			float caEnv        = v.vAnim2.x;
			float microJolt    = v.vAnim2.y;
			float darkHold     = v.vAnim2.z;
			float eyeBoost     = v.vAnim2.w;

			float reachProg    = v.vAnim3.x;
			float reachVis     = v.vAnim3.y;
			float sparkGate    = v.vAnim3.z;
			float breathAmp    = v.vAnim3.w;

			float fingerShiftY = v.vAnim4.x;
			float initPulse    = v.vAnim4.y;
			float settle       = v.vAnim4.z;
			float waveTime     = v.vAnim4.w;

			//5B母图锚点
			const float2 eyeL  = float2( 0.5735f, 0.4785f );
			const float2 eyeR  = float2( 0.7060f, 0.4535f );
			const float2 palm  = float2( 0.8450f, 0.8920f );
			const float2 globe = float2( 0.3078f, 0.7102f );
			const float2 face  = float2( 0.6420f, 0.5020f );
			const float2 pivot = float2( 0.6200f, 0.5220f );
			const float BOT_BAR = 0.905f;

			float2 suv = clamp( ( artUV - pivot ) * invZoom + pivot + shakeOff, 0.001f, 0.999f );

			//双帧分离采样
			float4 mainTex = tex2D( MapTexture, float2( suv.x * 0.5f, suv.y ) );
			float popMaskBase = mainTex.a;
			float3 col = mainTex.rgb;

			float4 crackTex = tex2D( MapTexture, float2( 0.5f + suv.x * 0.5f, suv.y ) );

			//克制面部保护与微色散
			float dFace = length( ( suv - face ) / float2( 0.165f, 0.245f ) );
			float faceSafe = smoothstep( 0.68f, 1.14f, dFace );

			float2 dTipVec = suv - palm;
			float2 dirTip = dTipVec / ( length( dTipVec ) + 0.0001f );
			float caAmt = ( 0.0008f + 0.0055f * faceSafe ) * caEnv;
			float2 uvR = clamp( suv + dirTip * caAmt, 0.001f, 0.999f );
			float2 uvB = clamp( suv - dirTip * caAmt, 0.001f, 0.999f );
			col.r = lerp( col.r, tex2D( MapTexture, float2( uvR.x * 0.5f, uvR.y ) ).r, saturate( caEnv ) * 0.72f );
			col.b = lerp( col.b, tex2D( MapTexture, float2( uvB.x * 0.5f, uvB.y ) ).b, saturate( caEnv ) * 0.78f );

			//双眸杏仁紫瞳柔光
			float2 dEyeL = float2( ( suv.x - eyeL.x ) * 1.7778f, suv.y - eyeL.y );
			float2 dEyeR = float2( ( suv.x - eyeR.x ) * 1.7778f, suv.y - eyeR.y );
			float2 gTiltL = float2( dEyeL.x * 0.9949f - dEyeL.y * 0.1011f, dEyeL.x * 0.1011f + dEyeL.y * 0.9949f );
			float2 gTiltR = float2( dEyeR.x * 0.9949f - dEyeR.y * 0.1011f, dEyeR.x * 0.1011f + dEyeR.y * 0.9949f );

			float2 gTiltXAbs = abs( float2( gTiltL.x, gTiltR.x ) );
			float2 taper = max( 0.35f, 1.0f - 0.55f * saturate( gTiltXAbs / 0.056f ) );
			float2 mAlmond = float2(
				length( float2( gTiltL.x / 0.054f, gTiltL.y / ( 0.025f * taper.x ) ) ),
				length( float2( gTiltR.x / 0.054f, gTiltR.y / ( 0.025f * taper.y ) ) )
			);
			float2 mIris = float2(
				length( float2( gTiltL.x / 0.036f, gTiltL.y / ( 0.023f * taper.x ) ) ),
				length( float2( gTiltR.x / 0.036f, gTiltR.y / ( 0.023f * taper.y ) ) )
			);
			float eyeAlmond = max( 1.0f - smoothstep( 0.48f, 1.00f, mAlmond.x ), 1.0f - smoothstep( 0.48f, 1.00f, mAlmond.y ) );
			float eyeCore = max( 1.0f - smoothstep( 0.16f, 0.92f, mIris.x ), 1.0f - smoothstep( 0.16f, 0.92f, mIris.y ) ) * eyeAlmond;
			float eyePin = max( 1.0f - smoothstep( 0.00f, 0.30f, mIris.x ), 1.0f - smoothstep( 0.00f, 0.30f, mIris.y ) ) * eyeAlmond;
			float2 glintV = ( 1.0f - smoothstep( 0.0009f, 0.0045f, abs( float2( gTiltL.y, gTiltR.y ) + 0.0018f ) ) )
			              * ( 1.0f - smoothstep( 0.006f, 0.045f, gTiltXAbs ) );
			float eyeGlint = max( glintV.x, glintV.y ) * eyeAlmond;

			//暗殿丝绒凝视向主画面柔和显影
			float faceContour = ( 1.0f - smoothstep( 0.42f, 1.05f, dFace ) ) * 0.048f;
			float eyeKeep = saturate( max( eyeAlmond * 0.85f, max( eyeCore * 1.25f, eyeGlint * 1.35f ) ) );
			col *= lerp( 1.0f, lerp( 0.038f + faceContour, 1.32f, eyeKeep ), darkHold );
			col += ( float3( 0.38f, 0.16f, 0.70f ) * eyeCore
			       + float3( 0.70f, 0.52f, 0.98f ) * eyePin
			       + float3( 0.92f, 0.94f, 1.00f ) * eyeGlint * 0.92f ) * eyeBoost * 0.48f;

			//水晶球寒霜暗流
			float2 gVec = ( suv - globe ) / float2( 0.112f, 0.192f );
			float gRad = length( gVec );
			float gAng = atan2( gVec.y, gVec.x );
			float globeMask = ( 1.0f - smoothstep( 0.58f, 1.00f, gRad ) ) * ( 1.0f - darkHold * 0.90f );
			float spiralA = 0.5f + 0.5f * sin( gAng * 2.0f - gRad * 5.2f + Time * 1.15f );
			float spiralB = 0.5f + 0.5f * sin( gAng * 3.0f + gRad * 3.8f - Time * 0.82f + 1.4f );
			float3 globeTint = lerp( float3( 0.036f, 0.054f, 0.132f ), float3( 0.084f, 0.124f, 0.218f ), spiralA * 0.65f + spiralB * 0.35f );
			col += globeTint * ( 0.45f + 0.55f * spiralA ) * globeMask * ( 0.88f + 0.35f * caEnv );

			float3 fgCol = col;

			//路径生长时间解码与前沿微火花
			float growTime = crackTex.g;
			float4 grS = smoothstep(
				float4( growTime - 0.034f, growTime - 0.024f, growTime,          BOT_BAR - 0.0010f ),
				float4( growTime + 0.008f, growTime,          growTime + 0.052f, BOT_BAR + 0.0010f ),
				float4( crackProg,         crackProg,         crackProg,         suv.y )
			);
			float visGate  = 1.0f - darkHold * 0.85f;
			float crackVis = crackTex.a * grS.x * visGate;
			float tipSpark = grS.y * ( 1.0f - grS.z ) * crackTex.a * sparkGate;
			float outBot   = grS.w;

			//Layer1轻度暗角与底部纯黑按钮底栏
			float vigDist = length( ( screenUV - float2( 0.54f, 0.46f ) ) / float2( 0.68f, 0.64f ) );
			col *= 1.0f - 0.14f * smoothstep( 0.74f, 1.28f, vigDist );
			float innerRim = ( 1.0f - smoothstep( 0.0f, 0.0080f, max( 0.0f, BOT_BAR - suv.y ) ) ) * ( 1.0f - outBot );
			col *= 1.0f - 0.25f * innerRim;
			col = lerp( col, float3( 0.010f, 0.011f, 0.016f ), outBot );

			//Layer2底部冷银玻璃界线与裂口折射错位
			float refractShift = sin( ( suv.x + suv.y ) * 48.0f ) * 0.0024f * smoothstep( 0.10f, 0.52f, crackVis );
			float cineLine = 1.0f - smoothstep( 0.0008f, 0.0024f, abs( suv.y + refractShift - BOT_BAR ) );
			float lineSpark = cineLine * ( crackVis * 1.35f + tipSpark * 1.75f );
			float3 lineCol = lerp( float3( 0.86f, 0.89f, 0.96f ), float3( 0.97f, 0.99f, 1.00f ), saturate( lineSpark ) );
			col = lerp( col, lineCol, saturate( cineLine * 0.86f + lineSpark * 0.42f ) );

			//Layer3沿路径缓慢生长的钢化玻璃裂痕
			float sweepWave = 0.5f + 0.5f * sin( artUV.x * 8.5f - artUV.y * 6.2f - waveTime );
			float breathGlint = pow( max( 0.0001f, sweepWave ), 4.0f ) * breathAmp;
			float impactFlare = initPulse * 0.42f + microJolt * 0.48f;
			float3 coreIce = lerp( float3( 0.78f, 0.86f, 0.98f ), float3( 0.95f, 0.97f, 1.00f ), crackTex.r );
			float3 prismCol = lerp( coreIce, float3( 0.72f, 0.64f, 0.98f ), crackTex.b * 0.34f );
			float3 crackRgb = prismCol * ( 0.95f + breathGlint * 0.40f + impactFlare * 0.42f )
			                + float3( 0.88f, 0.94f, 1.00f ) * tipSpark * 1.05f;
			col = lerp( col, saturate( crackRgb ), saturate( crackVis * 0.90f + tipSpark * 0.58f ) );
			col += float3( 0.34f, 0.42f, 0.60f ) * lineSpark * 0.35f;

			//Layer4底栏外玉指缓缓探出动画与前景实体浮于碎裂玻璃最前方
			float2 slideUV = clamp( float2( suv.x, suv.y - fingerShiftY * outBot ), 0.001f, 0.999f );
			float4 slideTex = tex2D( MapTexture, float2( slideUV.x * 0.5f, slideUV.y ) );
			float reachDepth = 1.0f - smoothstep( BOT_BAR + reachProg * 0.095f - 0.008f, BOT_BAR + reachProg * 0.095f + 0.008f, suv.y );
			float botFingerMask = slideTex.a * reachVis * reachDepth;
			float popMask = lerp( popMaskBase * visGate, botFingerMask, outBot );
			float3 handRgb = lerp( fgCol, slideTex.rgb * ( 1.0f - darkHold * 0.85f ), outBot );

			float2 shUV1 = clamp( slideUV + float2( 0.0055f, -0.0075f ), 0.001f, 0.999f );
			float2 shUV2 = clamp( slideUV + float2( 0.0110f, -0.0145f ), 0.001f, 0.999f );
			float popSh1 = tex2D( MapTexture, float2( shUV1.x * 0.5f, shUV1.y ) ).a;
			float popSh2 = tex2D( MapTexture, float2( shUV2.x * 0.5f, shUV2.y ) ).a;
			float popShadow = saturate( popSh1 * 0.65f + popSh2 * 0.35f ) * ( 1.0f - popMask ) * reachVis;
			col *= 1.0f - popShadow * ( 0.22f + 0.65f * saturate( cineLine * 1.40f + outBot * 0.60f ) );

			float popEdge = saturate( popMask * ( 1.0f - popMask ) * 3.4f ) * outBot;
			float reachGlow = ( 1.0f - reachProg ) * reachVis * outBot * 0.14f;
			float popBoost = 1.0f + 0.09f * saturate( outBot + cineLine );
			float3 popOutCol = handRgb * popBoost + float3( 0.16f, 0.19f, 0.30f ) * ( popEdge + reachGlow );
			col = lerp( col, saturate( popOutCol ), popMask );

			return float4( saturate( col ), 1.0f ) * Color;
		}
	]]
}

RasterizerState RasterizerStateNoCulling
{
	FillMode = "FILL_SOLID"
	CullMode = "CULL_NONE"
	FrontCCW = no
}

BlendState BlendState
{
	BlendEnable = yes
	SourceBlend = "SRC_ALPHA"
	DestBlend = "INV_SRC_ALPHA"
}

Effect Up      { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState"  RasterizerState = "RasterizerStateNoCulling" }
Effect Down    { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState"  RasterizerState = "RasterizerStateNoCulling" }
Effect Disable { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState"  RasterizerState = "RasterizerStateNoCulling" }
Effect Over    { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState"  RasterizerState = "RasterizerStateNoCulling" }
