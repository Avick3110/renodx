// Cyberpunk 2077 2.5: LUT builder Lottes max-channel lowbit, vanilla 1:1 baseline (no RenoDX changes).
// 0x5384B712 cs_6_0, decompiled from the game bytecode with RenoDX decomp.exe;
// original bytecode and raw decompiler output live outside src/ in tmp/cp2077/original/ (0x5384B712.cs.cso, 0x5384B712.cs_6_0.hlsl).
// Decompiler fixes: none needed.

Texture3D<float4> t0[8] : register(t0);

RWTexture3D<float4> u0 : register(u0);

cbuffer cb6 : register(b6) {
  struct SColorGrading {
    float4 SColorGrading_000;
    float4 SColorGrading_016;
    float4 SColorGrading_032;
    float3 SColorGrading_048;
    float SColorGrading_060;
    float3 SColorGrading_064;
    float SColorGrading_076;
    float3 SColorGrading_080;
    float SColorGrading_092;
    float3 SColorGrading_096;
    float SColorGrading_108;
    float SColorGrading_112;
    float SColorGrading_116;
    float SColorGrading_120;
    float SColorGrading_124;
  } COM_000 : packoffset(c000.x);
  struct LottesTonemapperParams {
    float LottesTonemapperParams_000;
    float LottesTonemapperParams_004;
    float LottesTonemapperParams_008;
    float LottesTonemapperParams_012;
    float3 LottesTonemapperParams_016;
    float LottesTonemapperParams_028;
    float3 LottesTonemapperParams_032;
    float LottesTonemapperParams_044;
  } COM_128 : packoffset(c008.x);
  struct InputLutSettings {
    float InputLutSettings_000;
    float InputLutSettings_004;
    float InputLutSettings_008;
    int InputLutSettings_012;
  } COM_176[8] : packoffset(c011.x);
  int COM_304 : packoffset(c019.x);
  int COM_308 : packoffset(c019.y);
  float COM_312 : packoffset(c019.z);
  float COM_316 : packoffset(c019.w);
  int COM_320 : packoffset(c020.x);
  int COM_324 : packoffset(c020.y);
  float COM_328 : packoffset(c020.z);
  int COM_332 : packoffset(c020.w);
  float COM_336 : packoffset(c021.x);
  float3 COM_340 : packoffset(c021.y);
};

SamplerState s0 : register(s0);

[numthreads(8, 8, 8)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  float _7 = float((uint)SV_DispatchThreadID.x);
  float _8 = float((uint)SV_DispatchThreadID.y);
  float _9 = float((uint)SV_DispatchThreadID.z);
  uint _12 = (int)(COM_308) + -1u;
  float _13 = float((uint)_12);
  float _14 = _7 / _13;
  float _15 = _8 / _13;
  float _16 = _9 / _13;
  float _19 = _14 - COM_316;
  float _20 = _15 - COM_316;
  float _21 = _16 - COM_316;
  float _23 = _19 / COM_312;
  float _24 = _20 / COM_312;
  float _25 = _21 / COM_312;
  float _26 = exp2(_23);
  float _27 = exp2(_24);
  float _28 = exp2(_25);
  float _33 = COM_000.SColorGrading_108 - COM_000.SColorGrading_092;
  float _34 = 1.0f - COM_000.SColorGrading_108;
  float _35 = _26 / COM_000.SColorGrading_092;
  float _36 = _27 / COM_000.SColorGrading_092;
  float _37 = _28 / COM_000.SColorGrading_092;
  float _42 = 1.0f - COM_000.SColorGrading_064.x;
  float _43 = 1.0f - COM_000.SColorGrading_064.y;
  float _44 = 1.0f - COM_000.SColorGrading_064.z;
  float _45 = _42 * _35;
  float _46 = _43 * _36;
  float _47 = _44 * _37;
  float _48 = _45 + COM_000.SColorGrading_064.x;
  float _49 = _46 + COM_000.SColorGrading_064.y;
  float _50 = _47 + COM_000.SColorGrading_064.z;
  float _51 = _26 - COM_000.SColorGrading_092;
  float _52 = _27 - COM_000.SColorGrading_092;
  float _53 = _28 - COM_000.SColorGrading_092;
  float _54 = _51 / _33;
  float _55 = _52 / _33;
  float _56 = _53 / _33;
  float _60 = COM_000.SColorGrading_080.x + 1.0f;
  float _61 = COM_000.SColorGrading_080.y + 1.0f;
  float _62 = COM_000.SColorGrading_080.z + 1.0f;
  float _63 = _54 * _33;
  float _64 = _63 * _60;
  float _65 = _55 * _33;
  float _66 = _65 * _61;
  float _67 = _56 * _33;
  float _68 = _67 * _62;
  float _69 = _64 + COM_000.SColorGrading_092;
  float _70 = _66 + COM_000.SColorGrading_092;
  float _71 = _68 + COM_000.SColorGrading_092;
  float _72 = _26 - COM_000.SColorGrading_108;
  float _73 = _27 - COM_000.SColorGrading_108;
  float _74 = _28 - COM_000.SColorGrading_108;
  float _75 = _72 / _34;
  float _76 = _73 / _34;
  float _77 = _74 / _34;
  float _81 = COM_000.SColorGrading_096.x + 1.0f;
  float _82 = COM_000.SColorGrading_096.y + 1.0f;
  float _83 = COM_000.SColorGrading_096.z + 1.0f;
  float _84 = _75 * _34;
  float _85 = _84 * _81;
  float _86 = _76 * _34;
  float _87 = _86 * _82;
  float _88 = _77 * _34;
  float _89 = _88 * _83;
  float _90 = _85 + COM_000.SColorGrading_108;
  float _91 = _87 + COM_000.SColorGrading_108;
  float _92 = _89 + COM_000.SColorGrading_108;
  bool _93 = (_26 < COM_000.SColorGrading_092);
  bool _94 = (_27 < COM_000.SColorGrading_092);
  bool _95 = (_28 < COM_000.SColorGrading_092);
  float _96 = float((bool)_93);
  float _97 = float((bool)_94);
  float _98 = float((bool)_95);
  float _99 = _96 * COM_000.SColorGrading_092;
  float _100 = _99 * _48;
  float _101 = _97 * COM_000.SColorGrading_092;
  float _102 = _101 * _49;
  float _103 = _98 * COM_000.SColorGrading_092;
  float _104 = _103 * _50;
  bool _105 = (_26 >= COM_000.SColorGrading_092);
  bool _106 = (_27 >= COM_000.SColorGrading_092);
  bool _107 = (_28 >= COM_000.SColorGrading_092);
  bool _108 = (_26 <= COM_000.SColorGrading_108);
  bool _109 = (_27 <= COM_000.SColorGrading_108);
  bool _110 = (_28 <= COM_000.SColorGrading_108);
  bool _111 = _105 && _108;
  bool _112 = _106 && _109;
  bool _113 = _107 && _110;
  float _114 = float((bool)_111);
  float _115 = float((bool)_112);
  float _116 = float((bool)_113);
  float _117 = _69 * _114;
  float _118 = _70 * _115;
  float _119 = _71 * _116;
  float _120 = _117 + _100;
  float _121 = _118 + _102;
  float _122 = _119 + _104;
  bool _123 = (_26 > COM_000.SColorGrading_108);
  bool _124 = (_27 > COM_000.SColorGrading_108);
  bool _125 = (_28 > COM_000.SColorGrading_108);
  float _126 = float((bool)_123);
  float _127 = float((bool)_124);
  float _128 = float((bool)_125);
  float _129 = _90 * _126;
  float _130 = _91 * _127;
  float _131 = _92 * _128;
  float _132 = _120 + _129;
  float _133 = _121 + _130;
  float _134 = _122 + _131;
  float _147 = 1.0f - _132;
  float _148 = 1.0f - _133;
  float _149 = 1.0f - _134;
  float _150 = _147 * COM_000.SColorGrading_000.x;
  float _151 = _148 * COM_000.SColorGrading_000.y;
  float _152 = _149 * COM_000.SColorGrading_000.z;
  float _153 = _150 + _132;
  float _154 = _151 + _133;
  float _155 = _152 + _134;
  float _156 = _153 * COM_000.SColorGrading_032.x;
  float _157 = _154 * COM_000.SColorGrading_032.y;
  float _158 = _155 * COM_000.SColorGrading_032.z;
  float _163 = _156 + COM_000.SColorGrading_048.x;
  float _164 = _157 + COM_000.SColorGrading_048.y;
  float _165 = _158 + COM_000.SColorGrading_048.z;
  float _166 = max(_163, 0.0f);
  float _167 = max(_164, 0.0f);
  float _168 = max(_165, 0.0f);
  float _169 = log2(_166);
  float _170 = log2(_167);
  float _171 = log2(_168);
  float _172 = _169 * COM_000.SColorGrading_016.x;
  float _173 = _170 * COM_000.SColorGrading_016.y;
  float _174 = _171 * COM_000.SColorGrading_016.z;
  float _175 = exp2(_172);
  float _176 = exp2(_173);
  float _177 = exp2(_174);
  float _179 = _175 - COM_000.SColorGrading_076;
  float _180 = _176 - COM_000.SColorGrading_076;
  float _181 = _177 - COM_000.SColorGrading_076;
  float _184 = _179 * COM_000.SColorGrading_112;
  float _185 = _180 * COM_000.SColorGrading_112;
  float _186 = _181 * COM_000.SColorGrading_112;
  float _187 = _184 + COM_000.SColorGrading_076;
  float _188 = _185 + COM_000.SColorGrading_076;
  float _189 = _186 + COM_000.SColorGrading_076;
  float _191 = sin(COM_000.SColorGrading_120);
  float _192 = cos(COM_000.SColorGrading_120);
  float _193 = -0.0f - _191;
  float _194 = _191 * 0.8164966106414795f;
  float _195 = _192 * -0.40824830532073975f;
  float _196 = mad(0.7071067690849304f, _193, _195);
  float _197 = _191 * -0.40824830532073975f;
  float _198 = mad(0.7071067690849304f, _192, _197);
  float _199 = mad(-0.7071067690849304f, _193, _195);
  float _200 = mad(-0.7071067690849304f, _192, _197);
  float _201 = _192 * 0.6910010576248169f;
  float _202 = mad(_194, -0.37264999747276306f, _201);
  float _203 = mad(0.5352036952972412f, 0.5773500204086304f, _202);
  float _204 = _192 * -0.30899497866630554f;
  float _205 = mad(_194, 0.33445999026298523f, _204);
  float _206 = mad(0.5352036952972412f, 0.5773500204086304f, _205);
  float _207 = mad(_194, -1.0797499418258667f, _204);
  float _208 = mad(0.5352036952972412f, 0.5773500204086304f, _207);
  float _209 = _196 * 0.8463000059127808f;
  float _210 = mad(_198, -0.37264999747276306f, _209);
  float _211 = mad(1.0548189878463745f, 0.5773500204086304f, _210);
  float _212 = _196 * -0.3784399926662445f;
  float _213 = mad(_198, 0.33445999026298523f, _212);
  float _214 = mad(1.0548189878463745f, 0.5773500204086304f, _213);
  float _215 = mad(_198, -1.0797499418258667f, _212);
  float _216 = mad(1.0548189878463745f, 0.5773500204086304f, _215);
  float _217 = _199 * 0.8463000059127808f;
  float _218 = mad(_200, -0.37264999747276306f, _217);
  float _219 = mad(0.1420280933380127f, 0.5773500204086304f, _218);
  float _220 = _199 * -0.3784399926662445f;
  float _221 = mad(_200, 0.33445999026298523f, _220);
  float _222 = mad(0.1420280933380127f, 0.5773500204086304f, _221);
  float _223 = mad(_200, -1.0797499418258667f, _220);
  float _224 = mad(0.1420280933380127f, 0.5773500204086304f, _223);
  float _226 = 1.0f - COM_000.SColorGrading_116;
  float _227 = _226 * 0.29899999499320984f;
  float _228 = _227 + COM_000.SColorGrading_116;
  float _229 = _226 * 0.5870000123977661f;
  float _230 = _229 + COM_000.SColorGrading_116;
  float _231 = _226 * 0.11400000005960464f;
  float _232 = _231 + COM_000.SColorGrading_116;
  float _233 = _228 * _203;
  float _234 = mad(_206, _229, _233);
  float _235 = mad(_208, _231, _234);
  float _236 = _227 * _203;
  float _237 = mad(_206, _230, _236);
  float _238 = mad(_208, _231, _237);
  float _239 = mad(_206, _229, _236);
  float _240 = mad(_208, _232, _239);
  float _241 = _228 * _211;
  float _242 = mad(_214, _229, _241);
  float _243 = mad(_216, _231, _242);
  float _244 = _227 * _211;
  float _245 = mad(_214, _230, _244);
  float _246 = mad(_216, _231, _245);
  float _247 = mad(_214, _229, _244);
  float _248 = mad(_216, _232, _247);
  float _249 = _228 * _219;
  float _250 = mad(_222, _229, _249);
  float _251 = mad(_224, _231, _250);
  float _252 = _227 * _219;
  float _253 = mad(_222, _230, _252);
  float _254 = mad(_224, _231, _253);
  float _255 = mad(_222, _229, _252);
  float _256 = mad(_224, _232, _255);
  float _257 = _235 * _187;
  float _258 = mad(_188, _243, _257);
  float _259 = mad(_189, _251, _258);
  float _260 = _238 * _187;
  float _261 = mad(_188, _246, _260);
  float _262 = mad(_189, _254, _261);
  float _263 = _240 * _187;
  float _264 = mad(_188, _248, _263);
  float _265 = mad(_189, _256, _264);
  float _267 = COM_000.SColorGrading_060 + _259;
  float _268 = COM_000.SColorGrading_060 + _262;
  float _269 = COM_000.SColorGrading_060 + _265;
  bool _272 = (COM_324 != 1);
  bool _274 = (COM_304 == 0);
  bool _275 = _272 || _274;
  float _306;
  float _307;
  float _308;
  float _309;
  float _372;
  float _373;
  float _374;
  float _449;
  float _450;
  float _451;
  float _456;
  float _457;
  float _458;
  float _497;
  float _498;
  float _499;
  float _500;
  float _563;
  float _564;
  float _565;
  float _640;
  float _641;
  float _642;
  float _647;
  float _648;
  float _649;
  float _659;
  float _660;
  float _661;
  float _695;
  float _696;
  float _697;
  float _698;
  float _761;
  float _762;
  float _763;
  float _838;
  float _839;
  float _840;
  float _845;
  float _846;
  float _847;
  float _857;
  float _858;
  float _859;
  float _893;
  float _894;
  float _895;
  float _896;
  float _959;
  float _960;
  float _961;
  float _1036;
  float _1037;
  float _1038;
  float _1043;
  float _1044;
  float _1045;
  float _1055;
  float _1056;
  float _1057;
  float _1091;
  float _1092;
  float _1093;
  float _1094;
  float _1157;
  float _1158;
  float _1159;
  float _1234;
  float _1235;
  float _1236;
  float _1241;
  float _1242;
  float _1243;
  float _1253;
  float _1254;
  float _1255;
  float _1289;
  float _1290;
  float _1291;
  float _1292;
  float _1355;
  float _1356;
  float _1357;
  float _1432;
  float _1433;
  float _1434;
  float _1439;
  float _1440;
  float _1441;
  float _1451;
  float _1452;
  float _1453;
  float _1487;
  float _1488;
  float _1489;
  float _1490;
  float _1553;
  float _1554;
  float _1555;
  float _1630;
  float _1631;
  float _1632;
  float _1637;
  float _1638;
  float _1639;
  float _1649;
  float _1650;
  float _1651;
  float _1685;
  float _1686;
  float _1687;
  float _1688;
  float _1751;
  float _1752;
  float _1753;
  float _1828;
  float _1829;
  float _1830;
  float _1835;
  float _1836;
  float _1837;
  float _1847;
  float _1848;
  float _1849;
  float _1996;
  float _1997;
  float _1998;
  float _1999;
  float _2062;
  float _2063;
  float _2064;
  float _2139;
  float _2140;
  float _2141;
  float _2146;
  float _2147;
  float _2148;
  float _2187;
  float _2188;
  float _2189;
  float _2190;
  float _2253;
  float _2254;
  float _2255;
  float _2330;
  float _2331;
  float _2332;
  float _2337;
  float _2338;
  float _2339;
  float _2349;
  float _2350;
  float _2351;
  float _2385;
  float _2386;
  float _2387;
  float _2388;
  float _2451;
  float _2452;
  float _2453;
  float _2528;
  float _2529;
  float _2530;
  float _2535;
  float _2536;
  float _2537;
  float _2547;
  float _2548;
  float _2549;
  float _2583;
  float _2584;
  float _2585;
  float _2586;
  float _2649;
  float _2650;
  float _2651;
  float _2726;
  float _2727;
  float _2728;
  float _2733;
  float _2734;
  float _2735;
  float _2745;
  float _2746;
  float _2747;
  float _2781;
  float _2782;
  float _2783;
  float _2784;
  float _2847;
  float _2848;
  float _2849;
  float _2924;
  float _2925;
  float _2926;
  float _2931;
  float _2932;
  float _2933;
  float _2943;
  float _2944;
  float _2945;
  float _2979;
  float _2980;
  float _2981;
  float _2982;
  float _3045;
  float _3046;
  float _3047;
  float _3122;
  float _3123;
  float _3124;
  float _3129;
  float _3130;
  float _3131;
  float _3141;
  float _3142;
  float _3143;
  float _3177;
  float _3178;
  float _3179;
  float _3180;
  float _3243;
  float _3244;
  float _3245;
  float _3320;
  float _3321;
  float _3322;
  float _3327;
  float _3328;
  float _3329;
  float _3339;
  float _3340;
  float _3341;
  float _3375;
  float _3376;
  float _3377;
  float _3378;
  float _3441;
  float _3442;
  float _3443;
  float _3518;
  float _3519;
  float _3520;
  float _3525;
  float _3526;
  float _3527;
  float _3537;
  float _3538;
  float _3539;
  float _3557;
  float _3558;
  float _3559;
  if (!_275) {
    bool _279 = ((COM_176[0].InputLutSettings_000) > 0.0f);
    if (_279) {
      int _283 = (COM_176[0].InputLutSettings_012) & 15;
      int _284 = (uint)((int)(COM_176[0].InputLutSettings_012)) >> 4;
      int _285 = _284 & 15;
      bool _286 = ((uint)_283 < (uint)2);
      if (_286) {
        float _288 = max(_267, _268);
        float _289 = max(_288, _269);
        float _290 = max(_289, 9.999999974752427e-07f);
        float _291 = _290 * 1.9047620296478271f;
        float _292 = 5.809524059295654f - _291;
        float _293 = _292 * _290;
        float _294 = _293 + -0.42976200580596924f;
        float _295 = _294 * 0.25f;
        float _296 = 1.0f - _290;
        float _297 = abs(_296);
        bool _298 = (_297 < 0.5249999761581421f);
        float _299 = saturate(_290);
        float _300 = select(_298, _295, _299);
        float _301 = _300 / _290;
        float _302 = _301 * _267;
        float _303 = _301 * _268;
        float _304 = _301 * _269;
        _306 = _302;
        _307 = _303;
        _308 = _304;
        _309 = _301;
      } else {
        _306 = _267;
        _307 = _268;
        _308 = _269;
        _309 = 1.0f;
      }
      bool _310 = (_283 == 0);
      if (!_310) {
        bool _312 = (_283 == 1);
        if (!_312) {
          bool _314 = (_283 == 2);
          if (_314) {
            bool _316 = (_306 > 0.010591000318527222f);
            bool _317 = (_307 > 0.010591000318527222f);
            bool _318 = (_308 > 0.010591000318527222f);
            float _319 = _306 * 5.555555820465088f;
            float _320 = _307 * 5.555555820465088f;
            float _321 = _308 * 5.555555820465088f;
            float _322 = _319 + 0.052271999418735504f;
            float _323 = _320 + 0.052271999418735504f;
            float _324 = _321 + 0.052271999418735504f;
            float _325 = log2(_322);
            float _326 = log2(_323);
            float _327 = log2(_324);
            float _328 = _325 * 0.07441160827875137f;
            float _329 = _326 * 0.07441160827875137f;
            float _330 = _327 * 0.07441160827875137f;
            float _331 = _328 + 0.3855369985103607f;
            float _332 = _329 + 0.3855369985103607f;
            float _333 = _330 + 0.3855369985103607f;
            float _334 = _306 * 5.367654800415039f;
            float _335 = _307 * 5.367654800415039f;
            float _336 = _308 * 5.367654800415039f;
            float _337 = _334 + 0.09280899912118912f;
            float _338 = _335 + 0.09280899912118912f;
            float _339 = _336 + 0.09280899912118912f;
            float _340 = select(_316, _331, _337);
            float _341 = select(_317, _332, _338);
            float _342 = select(_318, _333, _339);
            _372 = _340;
            _373 = _341;
            _374 = _342;
          } else {
            _372 = _306;
            _373 = _307;
            _374 = _308;
          }
        } else {
          bool _344 = (_306 <= 0.0031308000907301903f);
          bool _345 = (_307 <= 0.0031308000907301903f);
          bool _346 = (_308 <= 0.0031308000907301903f);
          float _347 = _306 * 12.920000076293945f;
          float _348 = _307 * 12.920000076293945f;
          float _349 = _308 * 12.920000076293945f;
          float _350 = abs(_306);
          float _351 = abs(_307);
          float _352 = abs(_308);
          float _353 = log2(_350);
          float _354 = log2(_351);
          float _355 = log2(_352);
          float _356 = _353 * 0.4166666567325592f;
          float _357 = _354 * 0.4166666567325592f;
          float _358 = _355 * 0.4166666567325592f;
          float _359 = exp2(_356);
          float _360 = exp2(_357);
          float _361 = exp2(_358);
          float _362 = _359 * 1.0549999475479126f;
          float _363 = _360 * 1.0549999475479126f;
          float _364 = _361 * 1.0549999475479126f;
          float _365 = _362 + -0.054999999701976776f;
          float _366 = _363 + -0.054999999701976776f;
          float _367 = _364 + -0.054999999701976776f;
          float _368 = select(_344, _347, _365);
          float _369 = select(_345, _348, _366);
          float _370 = select(_346, _349, _367);
          _372 = _368;
          _373 = _369;
          _374 = _370;
        }
      } else {
        _372 = _306;
        _373 = _307;
        _374 = _308;
      }
      float _375 = (COM_176[0].InputLutSettings_000) * _372;
      float _376 = (COM_176[0].InputLutSettings_000) * _373;
      float _377 = (COM_176[0].InputLutSettings_000) * _374;
      float _379 = _375 + (COM_176[0].InputLutSettings_004);
      float _380 = _376 + (COM_176[0].InputLutSettings_004);
      float _381 = _377 + (COM_176[0].InputLutSettings_004);
      float4 _383 = t0[0u].SampleLevel(s0, float3(_379, _380, _381), 0.0f);
      bool _387 = (_285 == 0);
      if (!_387) {
        bool _389 = (_285 == 1);
        if (!_389) {
          bool _391 = (_285 == 2);
          if (_391) {
            bool _393 = (_383.x > 0.1496579945087433f);
            bool _394 = (_383.y > 0.1496579945087433f);
            bool _395 = (_383.z > 0.1496579945087433f);
            float _396 = _383.x + -0.3855369985103607f;
            float _397 = _383.y + -0.3855369985103607f;
            float _398 = _383.z + -0.3855369985103607f;
            float _399 = _396 * 13.438764572143555f;
            float _400 = _397 * 13.438764572143555f;
            float _401 = _398 * 13.438764572143555f;
            float _402 = exp2(_399);
            float _403 = exp2(_400);
            float _404 = exp2(_401);
            float _405 = _402 + -2.0f;
            float _406 = _403 + -2.0f;
            float _407 = _404 + -2.0f;
            float _408 = _405 * 0.17999999225139618f;
            float _409 = _406 * 0.17999999225139618f;
            float _410 = _407 * 0.17999999225139618f;
            float _411 = _383.x + -0.09280899912118912f;
            float _412 = _383.y + -0.09280899912118912f;
            float _413 = _383.z + -0.09280899912118912f;
            float _414 = _411 * 0.1863010972738266f;
            float _415 = _412 * 0.1863010972738266f;
            float _416 = _413 * 0.1863010972738266f;
            float _417 = select(_393, _408, _414);
            float _418 = select(_394, _409, _415);
            float _419 = select(_395, _410, _416);
            _449 = _417;
            _450 = _418;
            _451 = _419;
          } else {
            _449 = _383.x;
            _450 = _383.y;
            _451 = _383.z;
          }
        } else {
          bool _421 = (_383.x <= 0.040449999272823334f);
          bool _422 = (_383.y <= 0.040449999272823334f);
          bool _423 = (_383.z <= 0.040449999272823334f);
          float _424 = _383.x * 0.07739938050508499f;
          float _425 = _383.y * 0.07739938050508499f;
          float _426 = _383.z * 0.07739938050508499f;
          float _427 = _383.x + 0.054999999701976776f;
          float _428 = _383.y + 0.054999999701976776f;
          float _429 = _383.z + 0.054999999701976776f;
          float _430 = _427 * 0.9478673338890076f;
          float _431 = _428 * 0.9478673338890076f;
          float _432 = _429 * 0.9478673338890076f;
          float _433 = abs(_430);
          float _434 = abs(_431);
          float _435 = abs(_432);
          float _436 = log2(_433);
          float _437 = log2(_434);
          float _438 = log2(_435);
          float _439 = _436 * 2.4000000953674316f;
          float _440 = _437 * 2.4000000953674316f;
          float _441 = _438 * 2.4000000953674316f;
          float _442 = exp2(_439);
          float _443 = exp2(_440);
          float _444 = exp2(_441);
          float _445 = select(_421, _424, _442);
          float _446 = select(_422, _425, _443);
          float _447 = select(_423, _426, _444);
          _449 = _445;
          _450 = _446;
          _451 = _447;
        }
      } else {
        _449 = _383.x;
        _450 = _383.y;
        _451 = _383.z;
      }
      float _452 = _449 / _309;
      float _453 = _450 / _309;
      float _454 = _451 / _309;
      _456 = _452;
      _457 = _453;
      _458 = _454;
    } else {
      _456 = _267;
      _457 = _268;
      _458 = _269;
    }
    float _461 = (COM_176[0].InputLutSettings_008) * _456;
    float _462 = (COM_176[0].InputLutSettings_008) * _457;
    float _463 = (COM_176[0].InputLutSettings_008) * _458;
    bool _466 = ((uint)COM_304 > (uint)1);
    if (_466) {
      bool _470 = ((COM_176[1].InputLutSettings_000) > 0.0f);
      if (_470) {
        int _474 = (COM_176[1].InputLutSettings_012) & 15;
        int _475 = (uint)((int)(COM_176[1].InputLutSettings_012)) >> 4;
        int _476 = _475 & 15;
        bool _477 = ((uint)_474 < (uint)2);
        if (_477) {
          float _479 = max(_267, _268);
          float _480 = max(_479, _269);
          float _481 = max(_480, 9.999999974752427e-07f);
          float _482 = _481 * 1.9047620296478271f;
          float _483 = 5.809524059295654f - _482;
          float _484 = _483 * _481;
          float _485 = _484 + -0.42976200580596924f;
          float _486 = _485 * 0.25f;
          float _487 = 1.0f - _481;
          float _488 = abs(_487);
          bool _489 = (_488 < 0.5249999761581421f);
          float _490 = saturate(_481);
          float _491 = select(_489, _486, _490);
          float _492 = _491 / _481;
          float _493 = _492 * _267;
          float _494 = _492 * _268;
          float _495 = _492 * _269;
          _497 = _493;
          _498 = _494;
          _499 = _495;
          _500 = _492;
        } else {
          _497 = _267;
          _498 = _268;
          _499 = _269;
          _500 = 1.0f;
        }
        bool _501 = (_474 == 0);
        if (!_501) {
          bool _503 = (_474 == 1);
          if (!_503) {
            bool _505 = (_474 == 2);
            if (_505) {
              bool _507 = (_497 > 0.010591000318527222f);
              bool _508 = (_498 > 0.010591000318527222f);
              bool _509 = (_499 > 0.010591000318527222f);
              float _510 = _497 * 5.555555820465088f;
              float _511 = _498 * 5.555555820465088f;
              float _512 = _499 * 5.555555820465088f;
              float _513 = _510 + 0.052271999418735504f;
              float _514 = _511 + 0.052271999418735504f;
              float _515 = _512 + 0.052271999418735504f;
              float _516 = log2(_513);
              float _517 = log2(_514);
              float _518 = log2(_515);
              float _519 = _516 * 0.07441160827875137f;
              float _520 = _517 * 0.07441160827875137f;
              float _521 = _518 * 0.07441160827875137f;
              float _522 = _519 + 0.3855369985103607f;
              float _523 = _520 + 0.3855369985103607f;
              float _524 = _521 + 0.3855369985103607f;
              float _525 = _497 * 5.367654800415039f;
              float _526 = _498 * 5.367654800415039f;
              float _527 = _499 * 5.367654800415039f;
              float _528 = _525 + 0.09280899912118912f;
              float _529 = _526 + 0.09280899912118912f;
              float _530 = _527 + 0.09280899912118912f;
              float _531 = select(_507, _522, _528);
              float _532 = select(_508, _523, _529);
              float _533 = select(_509, _524, _530);
              _563 = _531;
              _564 = _532;
              _565 = _533;
            } else {
              _563 = _497;
              _564 = _498;
              _565 = _499;
            }
          } else {
            bool _535 = (_497 <= 0.0031308000907301903f);
            bool _536 = (_498 <= 0.0031308000907301903f);
            bool _537 = (_499 <= 0.0031308000907301903f);
            float _538 = _497 * 12.920000076293945f;
            float _539 = _498 * 12.920000076293945f;
            float _540 = _499 * 12.920000076293945f;
            float _541 = abs(_497);
            float _542 = abs(_498);
            float _543 = abs(_499);
            float _544 = log2(_541);
            float _545 = log2(_542);
            float _546 = log2(_543);
            float _547 = _544 * 0.4166666567325592f;
            float _548 = _545 * 0.4166666567325592f;
            float _549 = _546 * 0.4166666567325592f;
            float _550 = exp2(_547);
            float _551 = exp2(_548);
            float _552 = exp2(_549);
            float _553 = _550 * 1.0549999475479126f;
            float _554 = _551 * 1.0549999475479126f;
            float _555 = _552 * 1.0549999475479126f;
            float _556 = _553 + -0.054999999701976776f;
            float _557 = _554 + -0.054999999701976776f;
            float _558 = _555 + -0.054999999701976776f;
            float _559 = select(_535, _538, _556);
            float _560 = select(_536, _539, _557);
            float _561 = select(_537, _540, _558);
            _563 = _559;
            _564 = _560;
            _565 = _561;
          }
        } else {
          _563 = _497;
          _564 = _498;
          _565 = _499;
        }
        float _566 = (COM_176[1].InputLutSettings_000) * _563;
        float _567 = (COM_176[1].InputLutSettings_000) * _564;
        float _568 = (COM_176[1].InputLutSettings_000) * _565;
        float _570 = _566 + (COM_176[1].InputLutSettings_004);
        float _571 = _567 + (COM_176[1].InputLutSettings_004);
        float _572 = _568 + (COM_176[1].InputLutSettings_004);
        float4 _574 = t0[1u].SampleLevel(s0, float3(_570, _571, _572), 0.0f);
        bool _578 = (_476 == 0);
        if (!_578) {
          bool _580 = (_476 == 1);
          if (!_580) {
            bool _582 = (_476 == 2);
            if (_582) {
              bool _584 = (_574.x > 0.1496579945087433f);
              bool _585 = (_574.y > 0.1496579945087433f);
              bool _586 = (_574.z > 0.1496579945087433f);
              float _587 = _574.x + -0.3855369985103607f;
              float _588 = _574.y + -0.3855369985103607f;
              float _589 = _574.z + -0.3855369985103607f;
              float _590 = _587 * 13.438764572143555f;
              float _591 = _588 * 13.438764572143555f;
              float _592 = _589 * 13.438764572143555f;
              float _593 = exp2(_590);
              float _594 = exp2(_591);
              float _595 = exp2(_592);
              float _596 = _593 + -2.0f;
              float _597 = _594 + -2.0f;
              float _598 = _595 + -2.0f;
              float _599 = _596 * 0.17999999225139618f;
              float _600 = _597 * 0.17999999225139618f;
              float _601 = _598 * 0.17999999225139618f;
              float _602 = _574.x + -0.09280899912118912f;
              float _603 = _574.y + -0.09280899912118912f;
              float _604 = _574.z + -0.09280899912118912f;
              float _605 = _602 * 0.1863010972738266f;
              float _606 = _603 * 0.1863010972738266f;
              float _607 = _604 * 0.1863010972738266f;
              float _608 = select(_584, _599, _605);
              float _609 = select(_585, _600, _606);
              float _610 = select(_586, _601, _607);
              _640 = _608;
              _641 = _609;
              _642 = _610;
            } else {
              _640 = _574.x;
              _641 = _574.y;
              _642 = _574.z;
            }
          } else {
            bool _612 = (_574.x <= 0.040449999272823334f);
            bool _613 = (_574.y <= 0.040449999272823334f);
            bool _614 = (_574.z <= 0.040449999272823334f);
            float _615 = _574.x * 0.07739938050508499f;
            float _616 = _574.y * 0.07739938050508499f;
            float _617 = _574.z * 0.07739938050508499f;
            float _618 = _574.x + 0.054999999701976776f;
            float _619 = _574.y + 0.054999999701976776f;
            float _620 = _574.z + 0.054999999701976776f;
            float _621 = _618 * 0.9478673338890076f;
            float _622 = _619 * 0.9478673338890076f;
            float _623 = _620 * 0.9478673338890076f;
            float _624 = abs(_621);
            float _625 = abs(_622);
            float _626 = abs(_623);
            float _627 = log2(_624);
            float _628 = log2(_625);
            float _629 = log2(_626);
            float _630 = _627 * 2.4000000953674316f;
            float _631 = _628 * 2.4000000953674316f;
            float _632 = _629 * 2.4000000953674316f;
            float _633 = exp2(_630);
            float _634 = exp2(_631);
            float _635 = exp2(_632);
            float _636 = select(_612, _615, _633);
            float _637 = select(_613, _616, _634);
            float _638 = select(_614, _617, _635);
            _640 = _636;
            _641 = _637;
            _642 = _638;
          }
        } else {
          _640 = _574.x;
          _641 = _574.y;
          _642 = _574.z;
        }
        float _643 = _640 / _500;
        float _644 = _641 / _500;
        float _645 = _642 / _500;
        _647 = _643;
        _648 = _644;
        _649 = _645;
      } else {
        _647 = _267;
        _648 = _268;
        _649 = _269;
      }
      float _652 = (COM_176[1].InputLutSettings_008) * _647;
      float _653 = (COM_176[1].InputLutSettings_008) * _648;
      float _654 = (COM_176[1].InputLutSettings_008) * _649;
      float _655 = _652 + _461;
      float _656 = _653 + _462;
      float _657 = _654 + _463;
      _659 = _655;
      _660 = _656;
      _661 = _657;
    } else {
      _659 = _461;
      _660 = _462;
      _661 = _463;
    }
    bool _664 = ((uint)COM_304 > (uint)2);
    if (_664) {
      bool _668 = ((COM_176[2].InputLutSettings_000) > 0.0f);
      if (_668) {
        int _672 = (COM_176[2].InputLutSettings_012) & 15;
        int _673 = (uint)((int)(COM_176[2].InputLutSettings_012)) >> 4;
        int _674 = _673 & 15;
        bool _675 = ((uint)_672 < (uint)2);
        if (_675) {
          float _677 = max(_267, _268);
          float _678 = max(_677, _269);
          float _679 = max(_678, 9.999999974752427e-07f);
          float _680 = _679 * 1.9047620296478271f;
          float _681 = 5.809524059295654f - _680;
          float _682 = _681 * _679;
          float _683 = _682 + -0.42976200580596924f;
          float _684 = _683 * 0.25f;
          float _685 = 1.0f - _679;
          float _686 = abs(_685);
          bool _687 = (_686 < 0.5249999761581421f);
          float _688 = saturate(_679);
          float _689 = select(_687, _684, _688);
          float _690 = _689 / _679;
          float _691 = _690 * _267;
          float _692 = _690 * _268;
          float _693 = _690 * _269;
          _695 = _691;
          _696 = _692;
          _697 = _693;
          _698 = _690;
        } else {
          _695 = _267;
          _696 = _268;
          _697 = _269;
          _698 = 1.0f;
        }
        bool _699 = (_672 == 0);
        if (!_699) {
          bool _701 = (_672 == 1);
          if (!_701) {
            bool _703 = (_672 == 2);
            if (_703) {
              bool _705 = (_695 > 0.010591000318527222f);
              bool _706 = (_696 > 0.010591000318527222f);
              bool _707 = (_697 > 0.010591000318527222f);
              float _708 = _695 * 5.555555820465088f;
              float _709 = _696 * 5.555555820465088f;
              float _710 = _697 * 5.555555820465088f;
              float _711 = _708 + 0.052271999418735504f;
              float _712 = _709 + 0.052271999418735504f;
              float _713 = _710 + 0.052271999418735504f;
              float _714 = log2(_711);
              float _715 = log2(_712);
              float _716 = log2(_713);
              float _717 = _714 * 0.07441160827875137f;
              float _718 = _715 * 0.07441160827875137f;
              float _719 = _716 * 0.07441160827875137f;
              float _720 = _717 + 0.3855369985103607f;
              float _721 = _718 + 0.3855369985103607f;
              float _722 = _719 + 0.3855369985103607f;
              float _723 = _695 * 5.367654800415039f;
              float _724 = _696 * 5.367654800415039f;
              float _725 = _697 * 5.367654800415039f;
              float _726 = _723 + 0.09280899912118912f;
              float _727 = _724 + 0.09280899912118912f;
              float _728 = _725 + 0.09280899912118912f;
              float _729 = select(_705, _720, _726);
              float _730 = select(_706, _721, _727);
              float _731 = select(_707, _722, _728);
              _761 = _729;
              _762 = _730;
              _763 = _731;
            } else {
              _761 = _695;
              _762 = _696;
              _763 = _697;
            }
          } else {
            bool _733 = (_695 <= 0.0031308000907301903f);
            bool _734 = (_696 <= 0.0031308000907301903f);
            bool _735 = (_697 <= 0.0031308000907301903f);
            float _736 = _695 * 12.920000076293945f;
            float _737 = _696 * 12.920000076293945f;
            float _738 = _697 * 12.920000076293945f;
            float _739 = abs(_695);
            float _740 = abs(_696);
            float _741 = abs(_697);
            float _742 = log2(_739);
            float _743 = log2(_740);
            float _744 = log2(_741);
            float _745 = _742 * 0.4166666567325592f;
            float _746 = _743 * 0.4166666567325592f;
            float _747 = _744 * 0.4166666567325592f;
            float _748 = exp2(_745);
            float _749 = exp2(_746);
            float _750 = exp2(_747);
            float _751 = _748 * 1.0549999475479126f;
            float _752 = _749 * 1.0549999475479126f;
            float _753 = _750 * 1.0549999475479126f;
            float _754 = _751 + -0.054999999701976776f;
            float _755 = _752 + -0.054999999701976776f;
            float _756 = _753 + -0.054999999701976776f;
            float _757 = select(_733, _736, _754);
            float _758 = select(_734, _737, _755);
            float _759 = select(_735, _738, _756);
            _761 = _757;
            _762 = _758;
            _763 = _759;
          }
        } else {
          _761 = _695;
          _762 = _696;
          _763 = _697;
        }
        float _764 = (COM_176[2].InputLutSettings_000) * _761;
        float _765 = (COM_176[2].InputLutSettings_000) * _762;
        float _766 = (COM_176[2].InputLutSettings_000) * _763;
        float _768 = _764 + (COM_176[2].InputLutSettings_004);
        float _769 = _765 + (COM_176[2].InputLutSettings_004);
        float _770 = _766 + (COM_176[2].InputLutSettings_004);
        float4 _772 = t0[2u].SampleLevel(s0, float3(_768, _769, _770), 0.0f);
        bool _776 = (_674 == 0);
        if (!_776) {
          bool _778 = (_674 == 1);
          if (!_778) {
            bool _780 = (_674 == 2);
            if (_780) {
              bool _782 = (_772.x > 0.1496579945087433f);
              bool _783 = (_772.y > 0.1496579945087433f);
              bool _784 = (_772.z > 0.1496579945087433f);
              float _785 = _772.x + -0.3855369985103607f;
              float _786 = _772.y + -0.3855369985103607f;
              float _787 = _772.z + -0.3855369985103607f;
              float _788 = _785 * 13.438764572143555f;
              float _789 = _786 * 13.438764572143555f;
              float _790 = _787 * 13.438764572143555f;
              float _791 = exp2(_788);
              float _792 = exp2(_789);
              float _793 = exp2(_790);
              float _794 = _791 + -2.0f;
              float _795 = _792 + -2.0f;
              float _796 = _793 + -2.0f;
              float _797 = _794 * 0.17999999225139618f;
              float _798 = _795 * 0.17999999225139618f;
              float _799 = _796 * 0.17999999225139618f;
              float _800 = _772.x + -0.09280899912118912f;
              float _801 = _772.y + -0.09280899912118912f;
              float _802 = _772.z + -0.09280899912118912f;
              float _803 = _800 * 0.1863010972738266f;
              float _804 = _801 * 0.1863010972738266f;
              float _805 = _802 * 0.1863010972738266f;
              float _806 = select(_782, _797, _803);
              float _807 = select(_783, _798, _804);
              float _808 = select(_784, _799, _805);
              _838 = _806;
              _839 = _807;
              _840 = _808;
            } else {
              _838 = _772.x;
              _839 = _772.y;
              _840 = _772.z;
            }
          } else {
            bool _810 = (_772.x <= 0.040449999272823334f);
            bool _811 = (_772.y <= 0.040449999272823334f);
            bool _812 = (_772.z <= 0.040449999272823334f);
            float _813 = _772.x * 0.07739938050508499f;
            float _814 = _772.y * 0.07739938050508499f;
            float _815 = _772.z * 0.07739938050508499f;
            float _816 = _772.x + 0.054999999701976776f;
            float _817 = _772.y + 0.054999999701976776f;
            float _818 = _772.z + 0.054999999701976776f;
            float _819 = _816 * 0.9478673338890076f;
            float _820 = _817 * 0.9478673338890076f;
            float _821 = _818 * 0.9478673338890076f;
            float _822 = abs(_819);
            float _823 = abs(_820);
            float _824 = abs(_821);
            float _825 = log2(_822);
            float _826 = log2(_823);
            float _827 = log2(_824);
            float _828 = _825 * 2.4000000953674316f;
            float _829 = _826 * 2.4000000953674316f;
            float _830 = _827 * 2.4000000953674316f;
            float _831 = exp2(_828);
            float _832 = exp2(_829);
            float _833 = exp2(_830);
            float _834 = select(_810, _813, _831);
            float _835 = select(_811, _814, _832);
            float _836 = select(_812, _815, _833);
            _838 = _834;
            _839 = _835;
            _840 = _836;
          }
        } else {
          _838 = _772.x;
          _839 = _772.y;
          _840 = _772.z;
        }
        float _841 = _838 / _698;
        float _842 = _839 / _698;
        float _843 = _840 / _698;
        _845 = _841;
        _846 = _842;
        _847 = _843;
      } else {
        _845 = _267;
        _846 = _268;
        _847 = _269;
      }
      float _850 = (COM_176[2].InputLutSettings_008) * _845;
      float _851 = (COM_176[2].InputLutSettings_008) * _846;
      float _852 = (COM_176[2].InputLutSettings_008) * _847;
      float _853 = _850 + _659;
      float _854 = _851 + _660;
      float _855 = _852 + _661;
      _857 = _853;
      _858 = _854;
      _859 = _855;
    } else {
      _857 = _659;
      _858 = _660;
      _859 = _661;
    }
    bool _862 = ((uint)COM_304 > (uint)3);
    if (_862) {
      bool _866 = ((COM_176[3].InputLutSettings_000) > 0.0f);
      if (_866) {
        int _870 = (COM_176[3].InputLutSettings_012) & 15;
        int _871 = (uint)((int)(COM_176[3].InputLutSettings_012)) >> 4;
        int _872 = _871 & 15;
        bool _873 = ((uint)_870 < (uint)2);
        if (_873) {
          float _875 = max(_267, _268);
          float _876 = max(_875, _269);
          float _877 = max(_876, 9.999999974752427e-07f);
          float _878 = _877 * 1.9047620296478271f;
          float _879 = 5.809524059295654f - _878;
          float _880 = _879 * _877;
          float _881 = _880 + -0.42976200580596924f;
          float _882 = _881 * 0.25f;
          float _883 = 1.0f - _877;
          float _884 = abs(_883);
          bool _885 = (_884 < 0.5249999761581421f);
          float _886 = saturate(_877);
          float _887 = select(_885, _882, _886);
          float _888 = _887 / _877;
          float _889 = _888 * _267;
          float _890 = _888 * _268;
          float _891 = _888 * _269;
          _893 = _889;
          _894 = _890;
          _895 = _891;
          _896 = _888;
        } else {
          _893 = _267;
          _894 = _268;
          _895 = _269;
          _896 = 1.0f;
        }
        bool _897 = (_870 == 0);
        if (!_897) {
          bool _899 = (_870 == 1);
          if (!_899) {
            bool _901 = (_870 == 2);
            if (_901) {
              bool _903 = (_893 > 0.010591000318527222f);
              bool _904 = (_894 > 0.010591000318527222f);
              bool _905 = (_895 > 0.010591000318527222f);
              float _906 = _893 * 5.555555820465088f;
              float _907 = _894 * 5.555555820465088f;
              float _908 = _895 * 5.555555820465088f;
              float _909 = _906 + 0.052271999418735504f;
              float _910 = _907 + 0.052271999418735504f;
              float _911 = _908 + 0.052271999418735504f;
              float _912 = log2(_909);
              float _913 = log2(_910);
              float _914 = log2(_911);
              float _915 = _912 * 0.07441160827875137f;
              float _916 = _913 * 0.07441160827875137f;
              float _917 = _914 * 0.07441160827875137f;
              float _918 = _915 + 0.3855369985103607f;
              float _919 = _916 + 0.3855369985103607f;
              float _920 = _917 + 0.3855369985103607f;
              float _921 = _893 * 5.367654800415039f;
              float _922 = _894 * 5.367654800415039f;
              float _923 = _895 * 5.367654800415039f;
              float _924 = _921 + 0.09280899912118912f;
              float _925 = _922 + 0.09280899912118912f;
              float _926 = _923 + 0.09280899912118912f;
              float _927 = select(_903, _918, _924);
              float _928 = select(_904, _919, _925);
              float _929 = select(_905, _920, _926);
              _959 = _927;
              _960 = _928;
              _961 = _929;
            } else {
              _959 = _893;
              _960 = _894;
              _961 = _895;
            }
          } else {
            bool _931 = (_893 <= 0.0031308000907301903f);
            bool _932 = (_894 <= 0.0031308000907301903f);
            bool _933 = (_895 <= 0.0031308000907301903f);
            float _934 = _893 * 12.920000076293945f;
            float _935 = _894 * 12.920000076293945f;
            float _936 = _895 * 12.920000076293945f;
            float _937 = abs(_893);
            float _938 = abs(_894);
            float _939 = abs(_895);
            float _940 = log2(_937);
            float _941 = log2(_938);
            float _942 = log2(_939);
            float _943 = _940 * 0.4166666567325592f;
            float _944 = _941 * 0.4166666567325592f;
            float _945 = _942 * 0.4166666567325592f;
            float _946 = exp2(_943);
            float _947 = exp2(_944);
            float _948 = exp2(_945);
            float _949 = _946 * 1.0549999475479126f;
            float _950 = _947 * 1.0549999475479126f;
            float _951 = _948 * 1.0549999475479126f;
            float _952 = _949 + -0.054999999701976776f;
            float _953 = _950 + -0.054999999701976776f;
            float _954 = _951 + -0.054999999701976776f;
            float _955 = select(_931, _934, _952);
            float _956 = select(_932, _935, _953);
            float _957 = select(_933, _936, _954);
            _959 = _955;
            _960 = _956;
            _961 = _957;
          }
        } else {
          _959 = _893;
          _960 = _894;
          _961 = _895;
        }
        float _962 = (COM_176[3].InputLutSettings_000) * _959;
        float _963 = (COM_176[3].InputLutSettings_000) * _960;
        float _964 = (COM_176[3].InputLutSettings_000) * _961;
        float _966 = _962 + (COM_176[3].InputLutSettings_004);
        float _967 = _963 + (COM_176[3].InputLutSettings_004);
        float _968 = _964 + (COM_176[3].InputLutSettings_004);
        float4 _970 = t0[3u].SampleLevel(s0, float3(_966, _967, _968), 0.0f);
        bool _974 = (_872 == 0);
        if (!_974) {
          bool _976 = (_872 == 1);
          if (!_976) {
            bool _978 = (_872 == 2);
            if (_978) {
              bool _980 = (_970.x > 0.1496579945087433f);
              bool _981 = (_970.y > 0.1496579945087433f);
              bool _982 = (_970.z > 0.1496579945087433f);
              float _983 = _970.x + -0.3855369985103607f;
              float _984 = _970.y + -0.3855369985103607f;
              float _985 = _970.z + -0.3855369985103607f;
              float _986 = _983 * 13.438764572143555f;
              float _987 = _984 * 13.438764572143555f;
              float _988 = _985 * 13.438764572143555f;
              float _989 = exp2(_986);
              float _990 = exp2(_987);
              float _991 = exp2(_988);
              float _992 = _989 + -2.0f;
              float _993 = _990 + -2.0f;
              float _994 = _991 + -2.0f;
              float _995 = _992 * 0.17999999225139618f;
              float _996 = _993 * 0.17999999225139618f;
              float _997 = _994 * 0.17999999225139618f;
              float _998 = _970.x + -0.09280899912118912f;
              float _999 = _970.y + -0.09280899912118912f;
              float _1000 = _970.z + -0.09280899912118912f;
              float _1001 = _998 * 0.1863010972738266f;
              float _1002 = _999 * 0.1863010972738266f;
              float _1003 = _1000 * 0.1863010972738266f;
              float _1004 = select(_980, _995, _1001);
              float _1005 = select(_981, _996, _1002);
              float _1006 = select(_982, _997, _1003);
              _1036 = _1004;
              _1037 = _1005;
              _1038 = _1006;
            } else {
              _1036 = _970.x;
              _1037 = _970.y;
              _1038 = _970.z;
            }
          } else {
            bool _1008 = (_970.x <= 0.040449999272823334f);
            bool _1009 = (_970.y <= 0.040449999272823334f);
            bool _1010 = (_970.z <= 0.040449999272823334f);
            float _1011 = _970.x * 0.07739938050508499f;
            float _1012 = _970.y * 0.07739938050508499f;
            float _1013 = _970.z * 0.07739938050508499f;
            float _1014 = _970.x + 0.054999999701976776f;
            float _1015 = _970.y + 0.054999999701976776f;
            float _1016 = _970.z + 0.054999999701976776f;
            float _1017 = _1014 * 0.9478673338890076f;
            float _1018 = _1015 * 0.9478673338890076f;
            float _1019 = _1016 * 0.9478673338890076f;
            float _1020 = abs(_1017);
            float _1021 = abs(_1018);
            float _1022 = abs(_1019);
            float _1023 = log2(_1020);
            float _1024 = log2(_1021);
            float _1025 = log2(_1022);
            float _1026 = _1023 * 2.4000000953674316f;
            float _1027 = _1024 * 2.4000000953674316f;
            float _1028 = _1025 * 2.4000000953674316f;
            float _1029 = exp2(_1026);
            float _1030 = exp2(_1027);
            float _1031 = exp2(_1028);
            float _1032 = select(_1008, _1011, _1029);
            float _1033 = select(_1009, _1012, _1030);
            float _1034 = select(_1010, _1013, _1031);
            _1036 = _1032;
            _1037 = _1033;
            _1038 = _1034;
          }
        } else {
          _1036 = _970.x;
          _1037 = _970.y;
          _1038 = _970.z;
        }
        float _1039 = _1036 / _896;
        float _1040 = _1037 / _896;
        float _1041 = _1038 / _896;
        _1043 = _1039;
        _1044 = _1040;
        _1045 = _1041;
      } else {
        _1043 = _267;
        _1044 = _268;
        _1045 = _269;
      }
      float _1048 = (COM_176[3].InputLutSettings_008) * _1043;
      float _1049 = (COM_176[3].InputLutSettings_008) * _1044;
      float _1050 = (COM_176[3].InputLutSettings_008) * _1045;
      float _1051 = _1048 + _857;
      float _1052 = _1049 + _858;
      float _1053 = _1050 + _859;
      _1055 = _1051;
      _1056 = _1052;
      _1057 = _1053;
    } else {
      _1055 = _857;
      _1056 = _858;
      _1057 = _859;
    }
    bool _1060 = ((uint)COM_304 > (uint)4);
    if (_1060) {
      bool _1064 = ((COM_176[4].InputLutSettings_000) > 0.0f);
      if (_1064) {
        int _1068 = (COM_176[4].InputLutSettings_012) & 15;
        int _1069 = (uint)((int)(COM_176[4].InputLutSettings_012)) >> 4;
        int _1070 = _1069 & 15;
        bool _1071 = ((uint)_1068 < (uint)2);
        if (_1071) {
          float _1073 = max(_267, _268);
          float _1074 = max(_1073, _269);
          float _1075 = max(_1074, 9.999999974752427e-07f);
          float _1076 = _1075 * 1.9047620296478271f;
          float _1077 = 5.809524059295654f - _1076;
          float _1078 = _1077 * _1075;
          float _1079 = _1078 + -0.42976200580596924f;
          float _1080 = _1079 * 0.25f;
          float _1081 = 1.0f - _1075;
          float _1082 = abs(_1081);
          bool _1083 = (_1082 < 0.5249999761581421f);
          float _1084 = saturate(_1075);
          float _1085 = select(_1083, _1080, _1084);
          float _1086 = _1085 / _1075;
          float _1087 = _1086 * _267;
          float _1088 = _1086 * _268;
          float _1089 = _1086 * _269;
          _1091 = _1087;
          _1092 = _1088;
          _1093 = _1089;
          _1094 = _1086;
        } else {
          _1091 = _267;
          _1092 = _268;
          _1093 = _269;
          _1094 = 1.0f;
        }
        bool _1095 = (_1068 == 0);
        if (!_1095) {
          bool _1097 = (_1068 == 1);
          if (!_1097) {
            bool _1099 = (_1068 == 2);
            if (_1099) {
              bool _1101 = (_1091 > 0.010591000318527222f);
              bool _1102 = (_1092 > 0.010591000318527222f);
              bool _1103 = (_1093 > 0.010591000318527222f);
              float _1104 = _1091 * 5.555555820465088f;
              float _1105 = _1092 * 5.555555820465088f;
              float _1106 = _1093 * 5.555555820465088f;
              float _1107 = _1104 + 0.052271999418735504f;
              float _1108 = _1105 + 0.052271999418735504f;
              float _1109 = _1106 + 0.052271999418735504f;
              float _1110 = log2(_1107);
              float _1111 = log2(_1108);
              float _1112 = log2(_1109);
              float _1113 = _1110 * 0.07441160827875137f;
              float _1114 = _1111 * 0.07441160827875137f;
              float _1115 = _1112 * 0.07441160827875137f;
              float _1116 = _1113 + 0.3855369985103607f;
              float _1117 = _1114 + 0.3855369985103607f;
              float _1118 = _1115 + 0.3855369985103607f;
              float _1119 = _1091 * 5.367654800415039f;
              float _1120 = _1092 * 5.367654800415039f;
              float _1121 = _1093 * 5.367654800415039f;
              float _1122 = _1119 + 0.09280899912118912f;
              float _1123 = _1120 + 0.09280899912118912f;
              float _1124 = _1121 + 0.09280899912118912f;
              float _1125 = select(_1101, _1116, _1122);
              float _1126 = select(_1102, _1117, _1123);
              float _1127 = select(_1103, _1118, _1124);
              _1157 = _1125;
              _1158 = _1126;
              _1159 = _1127;
            } else {
              _1157 = _1091;
              _1158 = _1092;
              _1159 = _1093;
            }
          } else {
            bool _1129 = (_1091 <= 0.0031308000907301903f);
            bool _1130 = (_1092 <= 0.0031308000907301903f);
            bool _1131 = (_1093 <= 0.0031308000907301903f);
            float _1132 = _1091 * 12.920000076293945f;
            float _1133 = _1092 * 12.920000076293945f;
            float _1134 = _1093 * 12.920000076293945f;
            float _1135 = abs(_1091);
            float _1136 = abs(_1092);
            float _1137 = abs(_1093);
            float _1138 = log2(_1135);
            float _1139 = log2(_1136);
            float _1140 = log2(_1137);
            float _1141 = _1138 * 0.4166666567325592f;
            float _1142 = _1139 * 0.4166666567325592f;
            float _1143 = _1140 * 0.4166666567325592f;
            float _1144 = exp2(_1141);
            float _1145 = exp2(_1142);
            float _1146 = exp2(_1143);
            float _1147 = _1144 * 1.0549999475479126f;
            float _1148 = _1145 * 1.0549999475479126f;
            float _1149 = _1146 * 1.0549999475479126f;
            float _1150 = _1147 + -0.054999999701976776f;
            float _1151 = _1148 + -0.054999999701976776f;
            float _1152 = _1149 + -0.054999999701976776f;
            float _1153 = select(_1129, _1132, _1150);
            float _1154 = select(_1130, _1133, _1151);
            float _1155 = select(_1131, _1134, _1152);
            _1157 = _1153;
            _1158 = _1154;
            _1159 = _1155;
          }
        } else {
          _1157 = _1091;
          _1158 = _1092;
          _1159 = _1093;
        }
        float _1160 = (COM_176[4].InputLutSettings_000) * _1157;
        float _1161 = (COM_176[4].InputLutSettings_000) * _1158;
        float _1162 = (COM_176[4].InputLutSettings_000) * _1159;
        float _1164 = _1160 + (COM_176[4].InputLutSettings_004);
        float _1165 = _1161 + (COM_176[4].InputLutSettings_004);
        float _1166 = _1162 + (COM_176[4].InputLutSettings_004);
        float4 _1168 = t0[4u].SampleLevel(s0, float3(_1164, _1165, _1166), 0.0f);
        bool _1172 = (_1070 == 0);
        if (!_1172) {
          bool _1174 = (_1070 == 1);
          if (!_1174) {
            bool _1176 = (_1070 == 2);
            if (_1176) {
              bool _1178 = (_1168.x > 0.1496579945087433f);
              bool _1179 = (_1168.y > 0.1496579945087433f);
              bool _1180 = (_1168.z > 0.1496579945087433f);
              float _1181 = _1168.x + -0.3855369985103607f;
              float _1182 = _1168.y + -0.3855369985103607f;
              float _1183 = _1168.z + -0.3855369985103607f;
              float _1184 = _1181 * 13.438764572143555f;
              float _1185 = _1182 * 13.438764572143555f;
              float _1186 = _1183 * 13.438764572143555f;
              float _1187 = exp2(_1184);
              float _1188 = exp2(_1185);
              float _1189 = exp2(_1186);
              float _1190 = _1187 + -2.0f;
              float _1191 = _1188 + -2.0f;
              float _1192 = _1189 + -2.0f;
              float _1193 = _1190 * 0.17999999225139618f;
              float _1194 = _1191 * 0.17999999225139618f;
              float _1195 = _1192 * 0.17999999225139618f;
              float _1196 = _1168.x + -0.09280899912118912f;
              float _1197 = _1168.y + -0.09280899912118912f;
              float _1198 = _1168.z + -0.09280899912118912f;
              float _1199 = _1196 * 0.1863010972738266f;
              float _1200 = _1197 * 0.1863010972738266f;
              float _1201 = _1198 * 0.1863010972738266f;
              float _1202 = select(_1178, _1193, _1199);
              float _1203 = select(_1179, _1194, _1200);
              float _1204 = select(_1180, _1195, _1201);
              _1234 = _1202;
              _1235 = _1203;
              _1236 = _1204;
            } else {
              _1234 = _1168.x;
              _1235 = _1168.y;
              _1236 = _1168.z;
            }
          } else {
            bool _1206 = (_1168.x <= 0.040449999272823334f);
            bool _1207 = (_1168.y <= 0.040449999272823334f);
            bool _1208 = (_1168.z <= 0.040449999272823334f);
            float _1209 = _1168.x * 0.07739938050508499f;
            float _1210 = _1168.y * 0.07739938050508499f;
            float _1211 = _1168.z * 0.07739938050508499f;
            float _1212 = _1168.x + 0.054999999701976776f;
            float _1213 = _1168.y + 0.054999999701976776f;
            float _1214 = _1168.z + 0.054999999701976776f;
            float _1215 = _1212 * 0.9478673338890076f;
            float _1216 = _1213 * 0.9478673338890076f;
            float _1217 = _1214 * 0.9478673338890076f;
            float _1218 = abs(_1215);
            float _1219 = abs(_1216);
            float _1220 = abs(_1217);
            float _1221 = log2(_1218);
            float _1222 = log2(_1219);
            float _1223 = log2(_1220);
            float _1224 = _1221 * 2.4000000953674316f;
            float _1225 = _1222 * 2.4000000953674316f;
            float _1226 = _1223 * 2.4000000953674316f;
            float _1227 = exp2(_1224);
            float _1228 = exp2(_1225);
            float _1229 = exp2(_1226);
            float _1230 = select(_1206, _1209, _1227);
            float _1231 = select(_1207, _1210, _1228);
            float _1232 = select(_1208, _1211, _1229);
            _1234 = _1230;
            _1235 = _1231;
            _1236 = _1232;
          }
        } else {
          _1234 = _1168.x;
          _1235 = _1168.y;
          _1236 = _1168.z;
        }
        float _1237 = _1234 / _1094;
        float _1238 = _1235 / _1094;
        float _1239 = _1236 / _1094;
        _1241 = _1237;
        _1242 = _1238;
        _1243 = _1239;
      } else {
        _1241 = _267;
        _1242 = _268;
        _1243 = _269;
      }
      float _1246 = (COM_176[4].InputLutSettings_008) * _1241;
      float _1247 = (COM_176[4].InputLutSettings_008) * _1242;
      float _1248 = (COM_176[4].InputLutSettings_008) * _1243;
      float _1249 = _1246 + _1055;
      float _1250 = _1247 + _1056;
      float _1251 = _1248 + _1057;
      _1253 = _1249;
      _1254 = _1250;
      _1255 = _1251;
    } else {
      _1253 = _1055;
      _1254 = _1056;
      _1255 = _1057;
    }
    bool _1258 = ((uint)COM_304 > (uint)5);
    if (_1258) {
      bool _1262 = ((COM_176[5].InputLutSettings_000) > 0.0f);
      if (_1262) {
        int _1266 = (COM_176[5].InputLutSettings_012) & 15;
        int _1267 = (uint)((int)(COM_176[5].InputLutSettings_012)) >> 4;
        int _1268 = _1267 & 15;
        bool _1269 = ((uint)_1266 < (uint)2);
        if (_1269) {
          float _1271 = max(_267, _268);
          float _1272 = max(_1271, _269);
          float _1273 = max(_1272, 9.999999974752427e-07f);
          float _1274 = _1273 * 1.9047620296478271f;
          float _1275 = 5.809524059295654f - _1274;
          float _1276 = _1275 * _1273;
          float _1277 = _1276 + -0.42976200580596924f;
          float _1278 = _1277 * 0.25f;
          float _1279 = 1.0f - _1273;
          float _1280 = abs(_1279);
          bool _1281 = (_1280 < 0.5249999761581421f);
          float _1282 = saturate(_1273);
          float _1283 = select(_1281, _1278, _1282);
          float _1284 = _1283 / _1273;
          float _1285 = _1284 * _267;
          float _1286 = _1284 * _268;
          float _1287 = _1284 * _269;
          _1289 = _1285;
          _1290 = _1286;
          _1291 = _1287;
          _1292 = _1284;
        } else {
          _1289 = _267;
          _1290 = _268;
          _1291 = _269;
          _1292 = 1.0f;
        }
        bool _1293 = (_1266 == 0);
        if (!_1293) {
          bool _1295 = (_1266 == 1);
          if (!_1295) {
            bool _1297 = (_1266 == 2);
            if (_1297) {
              bool _1299 = (_1289 > 0.010591000318527222f);
              bool _1300 = (_1290 > 0.010591000318527222f);
              bool _1301 = (_1291 > 0.010591000318527222f);
              float _1302 = _1289 * 5.555555820465088f;
              float _1303 = _1290 * 5.555555820465088f;
              float _1304 = _1291 * 5.555555820465088f;
              float _1305 = _1302 + 0.052271999418735504f;
              float _1306 = _1303 + 0.052271999418735504f;
              float _1307 = _1304 + 0.052271999418735504f;
              float _1308 = log2(_1305);
              float _1309 = log2(_1306);
              float _1310 = log2(_1307);
              float _1311 = _1308 * 0.07441160827875137f;
              float _1312 = _1309 * 0.07441160827875137f;
              float _1313 = _1310 * 0.07441160827875137f;
              float _1314 = _1311 + 0.3855369985103607f;
              float _1315 = _1312 + 0.3855369985103607f;
              float _1316 = _1313 + 0.3855369985103607f;
              float _1317 = _1289 * 5.367654800415039f;
              float _1318 = _1290 * 5.367654800415039f;
              float _1319 = _1291 * 5.367654800415039f;
              float _1320 = _1317 + 0.09280899912118912f;
              float _1321 = _1318 + 0.09280899912118912f;
              float _1322 = _1319 + 0.09280899912118912f;
              float _1323 = select(_1299, _1314, _1320);
              float _1324 = select(_1300, _1315, _1321);
              float _1325 = select(_1301, _1316, _1322);
              _1355 = _1323;
              _1356 = _1324;
              _1357 = _1325;
            } else {
              _1355 = _1289;
              _1356 = _1290;
              _1357 = _1291;
            }
          } else {
            bool _1327 = (_1289 <= 0.0031308000907301903f);
            bool _1328 = (_1290 <= 0.0031308000907301903f);
            bool _1329 = (_1291 <= 0.0031308000907301903f);
            float _1330 = _1289 * 12.920000076293945f;
            float _1331 = _1290 * 12.920000076293945f;
            float _1332 = _1291 * 12.920000076293945f;
            float _1333 = abs(_1289);
            float _1334 = abs(_1290);
            float _1335 = abs(_1291);
            float _1336 = log2(_1333);
            float _1337 = log2(_1334);
            float _1338 = log2(_1335);
            float _1339 = _1336 * 0.4166666567325592f;
            float _1340 = _1337 * 0.4166666567325592f;
            float _1341 = _1338 * 0.4166666567325592f;
            float _1342 = exp2(_1339);
            float _1343 = exp2(_1340);
            float _1344 = exp2(_1341);
            float _1345 = _1342 * 1.0549999475479126f;
            float _1346 = _1343 * 1.0549999475479126f;
            float _1347 = _1344 * 1.0549999475479126f;
            float _1348 = _1345 + -0.054999999701976776f;
            float _1349 = _1346 + -0.054999999701976776f;
            float _1350 = _1347 + -0.054999999701976776f;
            float _1351 = select(_1327, _1330, _1348);
            float _1352 = select(_1328, _1331, _1349);
            float _1353 = select(_1329, _1332, _1350);
            _1355 = _1351;
            _1356 = _1352;
            _1357 = _1353;
          }
        } else {
          _1355 = _1289;
          _1356 = _1290;
          _1357 = _1291;
        }
        float _1358 = (COM_176[5].InputLutSettings_000) * _1355;
        float _1359 = (COM_176[5].InputLutSettings_000) * _1356;
        float _1360 = (COM_176[5].InputLutSettings_000) * _1357;
        float _1362 = _1358 + (COM_176[5].InputLutSettings_004);
        float _1363 = _1359 + (COM_176[5].InputLutSettings_004);
        float _1364 = _1360 + (COM_176[5].InputLutSettings_004);
        float4 _1366 = t0[5u].SampleLevel(s0, float3(_1362, _1363, _1364), 0.0f);
        bool _1370 = (_1268 == 0);
        if (!_1370) {
          bool _1372 = (_1268 == 1);
          if (!_1372) {
            bool _1374 = (_1268 == 2);
            if (_1374) {
              bool _1376 = (_1366.x > 0.1496579945087433f);
              bool _1377 = (_1366.y > 0.1496579945087433f);
              bool _1378 = (_1366.z > 0.1496579945087433f);
              float _1379 = _1366.x + -0.3855369985103607f;
              float _1380 = _1366.y + -0.3855369985103607f;
              float _1381 = _1366.z + -0.3855369985103607f;
              float _1382 = _1379 * 13.438764572143555f;
              float _1383 = _1380 * 13.438764572143555f;
              float _1384 = _1381 * 13.438764572143555f;
              float _1385 = exp2(_1382);
              float _1386 = exp2(_1383);
              float _1387 = exp2(_1384);
              float _1388 = _1385 + -2.0f;
              float _1389 = _1386 + -2.0f;
              float _1390 = _1387 + -2.0f;
              float _1391 = _1388 * 0.17999999225139618f;
              float _1392 = _1389 * 0.17999999225139618f;
              float _1393 = _1390 * 0.17999999225139618f;
              float _1394 = _1366.x + -0.09280899912118912f;
              float _1395 = _1366.y + -0.09280899912118912f;
              float _1396 = _1366.z + -0.09280899912118912f;
              float _1397 = _1394 * 0.1863010972738266f;
              float _1398 = _1395 * 0.1863010972738266f;
              float _1399 = _1396 * 0.1863010972738266f;
              float _1400 = select(_1376, _1391, _1397);
              float _1401 = select(_1377, _1392, _1398);
              float _1402 = select(_1378, _1393, _1399);
              _1432 = _1400;
              _1433 = _1401;
              _1434 = _1402;
            } else {
              _1432 = _1366.x;
              _1433 = _1366.y;
              _1434 = _1366.z;
            }
          } else {
            bool _1404 = (_1366.x <= 0.040449999272823334f);
            bool _1405 = (_1366.y <= 0.040449999272823334f);
            bool _1406 = (_1366.z <= 0.040449999272823334f);
            float _1407 = _1366.x * 0.07739938050508499f;
            float _1408 = _1366.y * 0.07739938050508499f;
            float _1409 = _1366.z * 0.07739938050508499f;
            float _1410 = _1366.x + 0.054999999701976776f;
            float _1411 = _1366.y + 0.054999999701976776f;
            float _1412 = _1366.z + 0.054999999701976776f;
            float _1413 = _1410 * 0.9478673338890076f;
            float _1414 = _1411 * 0.9478673338890076f;
            float _1415 = _1412 * 0.9478673338890076f;
            float _1416 = abs(_1413);
            float _1417 = abs(_1414);
            float _1418 = abs(_1415);
            float _1419 = log2(_1416);
            float _1420 = log2(_1417);
            float _1421 = log2(_1418);
            float _1422 = _1419 * 2.4000000953674316f;
            float _1423 = _1420 * 2.4000000953674316f;
            float _1424 = _1421 * 2.4000000953674316f;
            float _1425 = exp2(_1422);
            float _1426 = exp2(_1423);
            float _1427 = exp2(_1424);
            float _1428 = select(_1404, _1407, _1425);
            float _1429 = select(_1405, _1408, _1426);
            float _1430 = select(_1406, _1409, _1427);
            _1432 = _1428;
            _1433 = _1429;
            _1434 = _1430;
          }
        } else {
          _1432 = _1366.x;
          _1433 = _1366.y;
          _1434 = _1366.z;
        }
        float _1435 = _1432 / _1292;
        float _1436 = _1433 / _1292;
        float _1437 = _1434 / _1292;
        _1439 = _1435;
        _1440 = _1436;
        _1441 = _1437;
      } else {
        _1439 = _267;
        _1440 = _268;
        _1441 = _269;
      }
      float _1444 = (COM_176[5].InputLutSettings_008) * _1439;
      float _1445 = (COM_176[5].InputLutSettings_008) * _1440;
      float _1446 = (COM_176[5].InputLutSettings_008) * _1441;
      float _1447 = _1444 + _1253;
      float _1448 = _1445 + _1254;
      float _1449 = _1446 + _1255;
      _1451 = _1447;
      _1452 = _1448;
      _1453 = _1449;
    } else {
      _1451 = _1253;
      _1452 = _1254;
      _1453 = _1255;
    }
    bool _1456 = ((uint)COM_304 > (uint)6);
    if (_1456) {
      bool _1460 = ((COM_176[6].InputLutSettings_000) > 0.0f);
      if (_1460) {
        int _1464 = (COM_176[6].InputLutSettings_012) & 15;
        int _1465 = (uint)((int)(COM_176[6].InputLutSettings_012)) >> 4;
        int _1466 = _1465 & 15;
        bool _1467 = ((uint)_1464 < (uint)2);
        if (_1467) {
          float _1469 = max(_267, _268);
          float _1470 = max(_1469, _269);
          float _1471 = max(_1470, 9.999999974752427e-07f);
          float _1472 = _1471 * 1.9047620296478271f;
          float _1473 = 5.809524059295654f - _1472;
          float _1474 = _1473 * _1471;
          float _1475 = _1474 + -0.42976200580596924f;
          float _1476 = _1475 * 0.25f;
          float _1477 = 1.0f - _1471;
          float _1478 = abs(_1477);
          bool _1479 = (_1478 < 0.5249999761581421f);
          float _1480 = saturate(_1471);
          float _1481 = select(_1479, _1476, _1480);
          float _1482 = _1481 / _1471;
          float _1483 = _1482 * _267;
          float _1484 = _1482 * _268;
          float _1485 = _1482 * _269;
          _1487 = _1483;
          _1488 = _1484;
          _1489 = _1485;
          _1490 = _1482;
        } else {
          _1487 = _267;
          _1488 = _268;
          _1489 = _269;
          _1490 = 1.0f;
        }
        bool _1491 = (_1464 == 0);
        if (!_1491) {
          bool _1493 = (_1464 == 1);
          if (!_1493) {
            bool _1495 = (_1464 == 2);
            if (_1495) {
              bool _1497 = (_1487 > 0.010591000318527222f);
              bool _1498 = (_1488 > 0.010591000318527222f);
              bool _1499 = (_1489 > 0.010591000318527222f);
              float _1500 = _1487 * 5.555555820465088f;
              float _1501 = _1488 * 5.555555820465088f;
              float _1502 = _1489 * 5.555555820465088f;
              float _1503 = _1500 + 0.052271999418735504f;
              float _1504 = _1501 + 0.052271999418735504f;
              float _1505 = _1502 + 0.052271999418735504f;
              float _1506 = log2(_1503);
              float _1507 = log2(_1504);
              float _1508 = log2(_1505);
              float _1509 = _1506 * 0.07441160827875137f;
              float _1510 = _1507 * 0.07441160827875137f;
              float _1511 = _1508 * 0.07441160827875137f;
              float _1512 = _1509 + 0.3855369985103607f;
              float _1513 = _1510 + 0.3855369985103607f;
              float _1514 = _1511 + 0.3855369985103607f;
              float _1515 = _1487 * 5.367654800415039f;
              float _1516 = _1488 * 5.367654800415039f;
              float _1517 = _1489 * 5.367654800415039f;
              float _1518 = _1515 + 0.09280899912118912f;
              float _1519 = _1516 + 0.09280899912118912f;
              float _1520 = _1517 + 0.09280899912118912f;
              float _1521 = select(_1497, _1512, _1518);
              float _1522 = select(_1498, _1513, _1519);
              float _1523 = select(_1499, _1514, _1520);
              _1553 = _1521;
              _1554 = _1522;
              _1555 = _1523;
            } else {
              _1553 = _1487;
              _1554 = _1488;
              _1555 = _1489;
            }
          } else {
            bool _1525 = (_1487 <= 0.0031308000907301903f);
            bool _1526 = (_1488 <= 0.0031308000907301903f);
            bool _1527 = (_1489 <= 0.0031308000907301903f);
            float _1528 = _1487 * 12.920000076293945f;
            float _1529 = _1488 * 12.920000076293945f;
            float _1530 = _1489 * 12.920000076293945f;
            float _1531 = abs(_1487);
            float _1532 = abs(_1488);
            float _1533 = abs(_1489);
            float _1534 = log2(_1531);
            float _1535 = log2(_1532);
            float _1536 = log2(_1533);
            float _1537 = _1534 * 0.4166666567325592f;
            float _1538 = _1535 * 0.4166666567325592f;
            float _1539 = _1536 * 0.4166666567325592f;
            float _1540 = exp2(_1537);
            float _1541 = exp2(_1538);
            float _1542 = exp2(_1539);
            float _1543 = _1540 * 1.0549999475479126f;
            float _1544 = _1541 * 1.0549999475479126f;
            float _1545 = _1542 * 1.0549999475479126f;
            float _1546 = _1543 + -0.054999999701976776f;
            float _1547 = _1544 + -0.054999999701976776f;
            float _1548 = _1545 + -0.054999999701976776f;
            float _1549 = select(_1525, _1528, _1546);
            float _1550 = select(_1526, _1529, _1547);
            float _1551 = select(_1527, _1530, _1548);
            _1553 = _1549;
            _1554 = _1550;
            _1555 = _1551;
          }
        } else {
          _1553 = _1487;
          _1554 = _1488;
          _1555 = _1489;
        }
        float _1556 = (COM_176[6].InputLutSettings_000) * _1553;
        float _1557 = (COM_176[6].InputLutSettings_000) * _1554;
        float _1558 = (COM_176[6].InputLutSettings_000) * _1555;
        float _1560 = _1556 + (COM_176[6].InputLutSettings_004);
        float _1561 = _1557 + (COM_176[6].InputLutSettings_004);
        float _1562 = _1558 + (COM_176[6].InputLutSettings_004);
        float4 _1564 = t0[6u].SampleLevel(s0, float3(_1560, _1561, _1562), 0.0f);
        bool _1568 = (_1466 == 0);
        if (!_1568) {
          bool _1570 = (_1466 == 1);
          if (!_1570) {
            bool _1572 = (_1466 == 2);
            if (_1572) {
              bool _1574 = (_1564.x > 0.1496579945087433f);
              bool _1575 = (_1564.y > 0.1496579945087433f);
              bool _1576 = (_1564.z > 0.1496579945087433f);
              float _1577 = _1564.x + -0.3855369985103607f;
              float _1578 = _1564.y + -0.3855369985103607f;
              float _1579 = _1564.z + -0.3855369985103607f;
              float _1580 = _1577 * 13.438764572143555f;
              float _1581 = _1578 * 13.438764572143555f;
              float _1582 = _1579 * 13.438764572143555f;
              float _1583 = exp2(_1580);
              float _1584 = exp2(_1581);
              float _1585 = exp2(_1582);
              float _1586 = _1583 + -2.0f;
              float _1587 = _1584 + -2.0f;
              float _1588 = _1585 + -2.0f;
              float _1589 = _1586 * 0.17999999225139618f;
              float _1590 = _1587 * 0.17999999225139618f;
              float _1591 = _1588 * 0.17999999225139618f;
              float _1592 = _1564.x + -0.09280899912118912f;
              float _1593 = _1564.y + -0.09280899912118912f;
              float _1594 = _1564.z + -0.09280899912118912f;
              float _1595 = _1592 * 0.1863010972738266f;
              float _1596 = _1593 * 0.1863010972738266f;
              float _1597 = _1594 * 0.1863010972738266f;
              float _1598 = select(_1574, _1589, _1595);
              float _1599 = select(_1575, _1590, _1596);
              float _1600 = select(_1576, _1591, _1597);
              _1630 = _1598;
              _1631 = _1599;
              _1632 = _1600;
            } else {
              _1630 = _1564.x;
              _1631 = _1564.y;
              _1632 = _1564.z;
            }
          } else {
            bool _1602 = (_1564.x <= 0.040449999272823334f);
            bool _1603 = (_1564.y <= 0.040449999272823334f);
            bool _1604 = (_1564.z <= 0.040449999272823334f);
            float _1605 = _1564.x * 0.07739938050508499f;
            float _1606 = _1564.y * 0.07739938050508499f;
            float _1607 = _1564.z * 0.07739938050508499f;
            float _1608 = _1564.x + 0.054999999701976776f;
            float _1609 = _1564.y + 0.054999999701976776f;
            float _1610 = _1564.z + 0.054999999701976776f;
            float _1611 = _1608 * 0.9478673338890076f;
            float _1612 = _1609 * 0.9478673338890076f;
            float _1613 = _1610 * 0.9478673338890076f;
            float _1614 = abs(_1611);
            float _1615 = abs(_1612);
            float _1616 = abs(_1613);
            float _1617 = log2(_1614);
            float _1618 = log2(_1615);
            float _1619 = log2(_1616);
            float _1620 = _1617 * 2.4000000953674316f;
            float _1621 = _1618 * 2.4000000953674316f;
            float _1622 = _1619 * 2.4000000953674316f;
            float _1623 = exp2(_1620);
            float _1624 = exp2(_1621);
            float _1625 = exp2(_1622);
            float _1626 = select(_1602, _1605, _1623);
            float _1627 = select(_1603, _1606, _1624);
            float _1628 = select(_1604, _1607, _1625);
            _1630 = _1626;
            _1631 = _1627;
            _1632 = _1628;
          }
        } else {
          _1630 = _1564.x;
          _1631 = _1564.y;
          _1632 = _1564.z;
        }
        float _1633 = _1630 / _1490;
        float _1634 = _1631 / _1490;
        float _1635 = _1632 / _1490;
        _1637 = _1633;
        _1638 = _1634;
        _1639 = _1635;
      } else {
        _1637 = _267;
        _1638 = _268;
        _1639 = _269;
      }
      float _1642 = (COM_176[6].InputLutSettings_008) * _1637;
      float _1643 = (COM_176[6].InputLutSettings_008) * _1638;
      float _1644 = (COM_176[6].InputLutSettings_008) * _1639;
      float _1645 = _1642 + _1451;
      float _1646 = _1643 + _1452;
      float _1647 = _1644 + _1453;
      _1649 = _1645;
      _1650 = _1646;
      _1651 = _1647;
    } else {
      _1649 = _1451;
      _1650 = _1452;
      _1651 = _1453;
    }
    bool _1654 = ((uint)COM_304 > (uint)7);
    if (_1654) {
      bool _1658 = ((COM_176[7].InputLutSettings_000) > 0.0f);
      if (_1658) {
        int _1662 = (COM_176[7].InputLutSettings_012) & 15;
        int _1663 = (uint)((int)(COM_176[7].InputLutSettings_012)) >> 4;
        int _1664 = _1663 & 15;
        bool _1665 = ((uint)_1662 < (uint)2);
        if (_1665) {
          float _1667 = max(_267, _268);
          float _1668 = max(_1667, _269);
          float _1669 = max(_1668, 9.999999974752427e-07f);
          float _1670 = _1669 * 1.9047620296478271f;
          float _1671 = 5.809524059295654f - _1670;
          float _1672 = _1671 * _1669;
          float _1673 = _1672 + -0.42976200580596924f;
          float _1674 = _1673 * 0.25f;
          float _1675 = 1.0f - _1669;
          float _1676 = abs(_1675);
          bool _1677 = (_1676 < 0.5249999761581421f);
          float _1678 = saturate(_1669);
          float _1679 = select(_1677, _1674, _1678);
          float _1680 = _1679 / _1669;
          float _1681 = _1680 * _267;
          float _1682 = _1680 * _268;
          float _1683 = _1680 * _269;
          _1685 = _1681;
          _1686 = _1682;
          _1687 = _1683;
          _1688 = _1680;
        } else {
          _1685 = _267;
          _1686 = _268;
          _1687 = _269;
          _1688 = 1.0f;
        }
        bool _1689 = (_1662 == 0);
        if (!_1689) {
          bool _1691 = (_1662 == 1);
          if (!_1691) {
            bool _1693 = (_1662 == 2);
            if (_1693) {
              bool _1695 = (_1685 > 0.010591000318527222f);
              bool _1696 = (_1686 > 0.010591000318527222f);
              bool _1697 = (_1687 > 0.010591000318527222f);
              float _1698 = _1685 * 5.555555820465088f;
              float _1699 = _1686 * 5.555555820465088f;
              float _1700 = _1687 * 5.555555820465088f;
              float _1701 = _1698 + 0.052271999418735504f;
              float _1702 = _1699 + 0.052271999418735504f;
              float _1703 = _1700 + 0.052271999418735504f;
              float _1704 = log2(_1701);
              float _1705 = log2(_1702);
              float _1706 = log2(_1703);
              float _1707 = _1704 * 0.07441160827875137f;
              float _1708 = _1705 * 0.07441160827875137f;
              float _1709 = _1706 * 0.07441160827875137f;
              float _1710 = _1707 + 0.3855369985103607f;
              float _1711 = _1708 + 0.3855369985103607f;
              float _1712 = _1709 + 0.3855369985103607f;
              float _1713 = _1685 * 5.367654800415039f;
              float _1714 = _1686 * 5.367654800415039f;
              float _1715 = _1687 * 5.367654800415039f;
              float _1716 = _1713 + 0.09280899912118912f;
              float _1717 = _1714 + 0.09280899912118912f;
              float _1718 = _1715 + 0.09280899912118912f;
              float _1719 = select(_1695, _1710, _1716);
              float _1720 = select(_1696, _1711, _1717);
              float _1721 = select(_1697, _1712, _1718);
              _1751 = _1719;
              _1752 = _1720;
              _1753 = _1721;
            } else {
              _1751 = _1685;
              _1752 = _1686;
              _1753 = _1687;
            }
          } else {
            bool _1723 = (_1685 <= 0.0031308000907301903f);
            bool _1724 = (_1686 <= 0.0031308000907301903f);
            bool _1725 = (_1687 <= 0.0031308000907301903f);
            float _1726 = _1685 * 12.920000076293945f;
            float _1727 = _1686 * 12.920000076293945f;
            float _1728 = _1687 * 12.920000076293945f;
            float _1729 = abs(_1685);
            float _1730 = abs(_1686);
            float _1731 = abs(_1687);
            float _1732 = log2(_1729);
            float _1733 = log2(_1730);
            float _1734 = log2(_1731);
            float _1735 = _1732 * 0.4166666567325592f;
            float _1736 = _1733 * 0.4166666567325592f;
            float _1737 = _1734 * 0.4166666567325592f;
            float _1738 = exp2(_1735);
            float _1739 = exp2(_1736);
            float _1740 = exp2(_1737);
            float _1741 = _1738 * 1.0549999475479126f;
            float _1742 = _1739 * 1.0549999475479126f;
            float _1743 = _1740 * 1.0549999475479126f;
            float _1744 = _1741 + -0.054999999701976776f;
            float _1745 = _1742 + -0.054999999701976776f;
            float _1746 = _1743 + -0.054999999701976776f;
            float _1747 = select(_1723, _1726, _1744);
            float _1748 = select(_1724, _1727, _1745);
            float _1749 = select(_1725, _1728, _1746);
            _1751 = _1747;
            _1752 = _1748;
            _1753 = _1749;
          }
        } else {
          _1751 = _1685;
          _1752 = _1686;
          _1753 = _1687;
        }
        float _1754 = (COM_176[7].InputLutSettings_000) * _1751;
        float _1755 = (COM_176[7].InputLutSettings_000) * _1752;
        float _1756 = (COM_176[7].InputLutSettings_000) * _1753;
        float _1758 = _1754 + (COM_176[7].InputLutSettings_004);
        float _1759 = _1755 + (COM_176[7].InputLutSettings_004);
        float _1760 = _1756 + (COM_176[7].InputLutSettings_004);
        float4 _1762 = t0[7u].SampleLevel(s0, float3(_1758, _1759, _1760), 0.0f);
        bool _1766 = (_1664 == 0);
        if (!_1766) {
          bool _1768 = (_1664 == 1);
          if (!_1768) {
            bool _1770 = (_1664 == 2);
            if (_1770) {
              bool _1772 = (_1762.x > 0.1496579945087433f);
              bool _1773 = (_1762.y > 0.1496579945087433f);
              bool _1774 = (_1762.z > 0.1496579945087433f);
              float _1775 = _1762.x + -0.3855369985103607f;
              float _1776 = _1762.y + -0.3855369985103607f;
              float _1777 = _1762.z + -0.3855369985103607f;
              float _1778 = _1775 * 13.438764572143555f;
              float _1779 = _1776 * 13.438764572143555f;
              float _1780 = _1777 * 13.438764572143555f;
              float _1781 = exp2(_1778);
              float _1782 = exp2(_1779);
              float _1783 = exp2(_1780);
              float _1784 = _1781 + -2.0f;
              float _1785 = _1782 + -2.0f;
              float _1786 = _1783 + -2.0f;
              float _1787 = _1784 * 0.17999999225139618f;
              float _1788 = _1785 * 0.17999999225139618f;
              float _1789 = _1786 * 0.17999999225139618f;
              float _1790 = _1762.x + -0.09280899912118912f;
              float _1791 = _1762.y + -0.09280899912118912f;
              float _1792 = _1762.z + -0.09280899912118912f;
              float _1793 = _1790 * 0.1863010972738266f;
              float _1794 = _1791 * 0.1863010972738266f;
              float _1795 = _1792 * 0.1863010972738266f;
              float _1796 = select(_1772, _1787, _1793);
              float _1797 = select(_1773, _1788, _1794);
              float _1798 = select(_1774, _1789, _1795);
              _1828 = _1796;
              _1829 = _1797;
              _1830 = _1798;
            } else {
              _1828 = _1762.x;
              _1829 = _1762.y;
              _1830 = _1762.z;
            }
          } else {
            bool _1800 = (_1762.x <= 0.040449999272823334f);
            bool _1801 = (_1762.y <= 0.040449999272823334f);
            bool _1802 = (_1762.z <= 0.040449999272823334f);
            float _1803 = _1762.x * 0.07739938050508499f;
            float _1804 = _1762.y * 0.07739938050508499f;
            float _1805 = _1762.z * 0.07739938050508499f;
            float _1806 = _1762.x + 0.054999999701976776f;
            float _1807 = _1762.y + 0.054999999701976776f;
            float _1808 = _1762.z + 0.054999999701976776f;
            float _1809 = _1806 * 0.9478673338890076f;
            float _1810 = _1807 * 0.9478673338890076f;
            float _1811 = _1808 * 0.9478673338890076f;
            float _1812 = abs(_1809);
            float _1813 = abs(_1810);
            float _1814 = abs(_1811);
            float _1815 = log2(_1812);
            float _1816 = log2(_1813);
            float _1817 = log2(_1814);
            float _1818 = _1815 * 2.4000000953674316f;
            float _1819 = _1816 * 2.4000000953674316f;
            float _1820 = _1817 * 2.4000000953674316f;
            float _1821 = exp2(_1818);
            float _1822 = exp2(_1819);
            float _1823 = exp2(_1820);
            float _1824 = select(_1800, _1803, _1821);
            float _1825 = select(_1801, _1804, _1822);
            float _1826 = select(_1802, _1805, _1823);
            _1828 = _1824;
            _1829 = _1825;
            _1830 = _1826;
          }
        } else {
          _1828 = _1762.x;
          _1829 = _1762.y;
          _1830 = _1762.z;
        }
        float _1831 = _1828 / _1688;
        float _1832 = _1829 / _1688;
        float _1833 = _1830 / _1688;
        _1835 = _1831;
        _1836 = _1832;
        _1837 = _1833;
      } else {
        _1835 = _267;
        _1836 = _268;
        _1837 = _269;
      }
      float _1840 = (COM_176[7].InputLutSettings_008) * _1835;
      float _1841 = (COM_176[7].InputLutSettings_008) * _1836;
      float _1842 = (COM_176[7].InputLutSettings_008) * _1837;
      float _1843 = _1840 + _1649;
      float _1844 = _1841 + _1650;
      float _1845 = _1842 + _1651;
      _1847 = _1843;
      _1848 = _1844;
      _1849 = _1845;
    } else {
      _1847 = _1649;
      _1848 = _1650;
      _1849 = _1651;
    }
  } else {
    _1847 = _267;
    _1848 = _268;
    _1849 = _269;
  }
  float _1852 = COM_328 * _1847;
  float _1853 = COM_328 * _1848;
  float _1854 = COM_328 * _1849;
  float _1858 = COM_128.LottesTonemapperParams_004 / COM_128.LottesTonemapperParams_000;
  float _1862 = COM_128.LottesTonemapperParams_028 / COM_128.LottesTonemapperParams_000;
  float _1865 = COM_128.LottesTonemapperParams_044 / COM_128.LottesTonemapperParams_000;
  float _1866 = log2(_1862);
  float _1867 = _1866 * COM_128.LottesTonemapperParams_008;
  float _1868 = exp2(_1867);
  float _1869 = log2(_1858);
  float _1870 = _1869 * COM_128.LottesTonemapperParams_008;
  float _1871 = exp2(_1870);
  float _1872 = _1871 * _1865;
  float _1873 = _1871 - _1872;
  float _1874 = _1868 * _1873;
  float _1875 = _1874 * _1865;
  float _1876 = _1871 - _1868;
  float _1877 = _1876 * _1865;
  float _1878 = _1875 / _1877;
  float _1879 = _1878 - _1868;
  float _1880 = _1868 * _1865;
  float _1881 = _1879 / _1880;
  float _1882 = _1874 / _1877;
  float _1883 = _1852 / COM_128.LottesTonemapperParams_000;
  float _1884 = _1853 / COM_128.LottesTonemapperParams_000;
  float _1885 = _1854 / COM_128.LottesTonemapperParams_000;
  float _1886 = max(_1884, _1885);
  float _1887 = max(_1883, _1886);
  float _1888 = _1883 / _1887;
  float _1889 = _1884 / _1887;
  float _1890 = _1885 / _1887;
  float _1891 = log2(_1887);
  float _1892 = _1891 * COM_128.LottesTonemapperParams_008;
  float _1893 = exp2(_1892);
  float _1894 = log2(_1893);
  float _1895 = exp2(_1894);
  float _1896 = _1895 * _1881;
  float _1897 = _1882 - _1896;
  float _1898 = _1893 / _1897;
  float _1902 = COM_128.LottesTonemapperParams_008 / COM_128.LottesTonemapperParams_032.x;
  float _1903 = COM_128.LottesTonemapperParams_008 / COM_128.LottesTonemapperParams_032.y;
  float _1904 = COM_128.LottesTonemapperParams_008 / COM_128.LottesTonemapperParams_032.z;
  float _1905 = abs(_1888);
  float _1906 = abs(_1889);
  float _1907 = abs(_1890);
  float _1908 = log2(_1905);
  float _1909 = log2(_1906);
  float _1910 = log2(_1907);
  float _1911 = _1908 * _1902;
  float _1912 = _1909 * _1903;
  float _1913 = _1910 * _1904;
  float _1914 = exp2(_1911);
  float _1915 = exp2(_1912);
  float _1916 = exp2(_1913);
  float _1920 = log2(_1898);
  float _1921 = _1920 * COM_128.LottesTonemapperParams_016.x;
  float _1922 = _1920 * COM_128.LottesTonemapperParams_016.y;
  float _1923 = _1920 * COM_128.LottesTonemapperParams_016.z;
  float _1924 = exp2(_1921);
  float _1925 = exp2(_1922);
  float _1926 = exp2(_1923);
  float _1927 = 1.0f - _1914;
  float _1928 = 1.0f - _1915;
  float _1929 = 1.0f - _1916;
  float _1930 = _1924 * _1927;
  float _1931 = _1925 * _1928;
  float _1932 = _1926 * _1929;
  float _1933 = _1930 + _1914;
  float _1934 = _1931 + _1915;
  float _1935 = _1932 + _1916;
  float _1936 = abs(_1933);
  float _1937 = abs(_1934);
  float _1938 = abs(_1935);
  float _1939 = log2(_1936);
  float _1940 = log2(_1937);
  float _1941 = log2(_1938);
  float _1942 = _1939 * COM_128.LottesTonemapperParams_032.x;
  float _1943 = _1940 * COM_128.LottesTonemapperParams_032.y;
  float _1944 = _1941 * COM_128.LottesTonemapperParams_032.z;
  float _1945 = exp2(_1942);
  float _1946 = exp2(_1943);
  float _1947 = exp2(_1944);
  float _1948 = _1945 * _1898;
  float _1949 = _1946 * _1898;
  float _1950 = _1947 * _1898;
  float _1951 = _1948 * COM_128.LottesTonemapperParams_000;
  float _1952 = _1949 * COM_128.LottesTonemapperParams_000;
  float _1953 = _1950 * COM_128.LottesTonemapperParams_000;
  float _1956 = _1951 * COM_336;
  float _1957 = _1952 * COM_336;
  float _1958 = _1953 * COM_336;
  bool _1961 = (COM_324 == 0);
  if (_1961) {
    bool _1965 = (COM_304 == 0);
    if (!_1965) {
      bool _1969 = ((COM_176[0].InputLutSettings_000) > 0.0f);
      if (_1969) {
        int _1973 = (COM_176[0].InputLutSettings_012) & 15;
        int _1974 = (uint)((int)(COM_176[0].InputLutSettings_012)) >> 4;
        int _1975 = _1974 & 15;
        bool _1976 = ((uint)_1973 < (uint)2);
        if (_1976) {
          float _1978 = max(_1956, _1957);
          float _1979 = max(_1978, _1958);
          float _1980 = max(_1979, 9.999999974752427e-07f);
          float _1981 = _1980 * 1.9047620296478271f;
          float _1982 = 5.809524059295654f - _1981;
          float _1983 = _1982 * _1980;
          float _1984 = _1983 + -0.42976200580596924f;
          float _1985 = _1984 * 0.25f;
          float _1986 = 1.0f - _1980;
          float _1987 = abs(_1986);
          bool _1988 = (_1987 < 0.5249999761581421f);
          float _1989 = saturate(_1980);
          float _1990 = select(_1988, _1985, _1989);
          float _1991 = _1990 / _1980;
          float _1992 = _1991 * _1956;
          float _1993 = _1991 * _1957;
          float _1994 = _1991 * _1958;
          _1996 = _1992;
          _1997 = _1993;
          _1998 = _1994;
          _1999 = _1991;
        } else {
          _1996 = _1956;
          _1997 = _1957;
          _1998 = _1958;
          _1999 = 1.0f;
        }
        bool _2000 = (_1973 == 0);
        if (!_2000) {
          bool _2002 = (_1973 == 1);
          if (!_2002) {
            bool _2004 = (_1973 == 2);
            if (_2004) {
              bool _2006 = (_1996 > 0.010591000318527222f);
              bool _2007 = (_1997 > 0.010591000318527222f);
              bool _2008 = (_1998 > 0.010591000318527222f);
              float _2009 = _1996 * 5.555555820465088f;
              float _2010 = _1997 * 5.555555820465088f;
              float _2011 = _1998 * 5.555555820465088f;
              float _2012 = _2009 + 0.052271999418735504f;
              float _2013 = _2010 + 0.052271999418735504f;
              float _2014 = _2011 + 0.052271999418735504f;
              float _2015 = log2(_2012);
              float _2016 = log2(_2013);
              float _2017 = log2(_2014);
              float _2018 = _2015 * 0.07441160827875137f;
              float _2019 = _2016 * 0.07441160827875137f;
              float _2020 = _2017 * 0.07441160827875137f;
              float _2021 = _2018 + 0.3855369985103607f;
              float _2022 = _2019 + 0.3855369985103607f;
              float _2023 = _2020 + 0.3855369985103607f;
              float _2024 = _1996 * 5.367654800415039f;
              float _2025 = _1997 * 5.367654800415039f;
              float _2026 = _1998 * 5.367654800415039f;
              float _2027 = _2024 + 0.09280899912118912f;
              float _2028 = _2025 + 0.09280899912118912f;
              float _2029 = _2026 + 0.09280899912118912f;
              float _2030 = select(_2006, _2021, _2027);
              float _2031 = select(_2007, _2022, _2028);
              float _2032 = select(_2008, _2023, _2029);
              _2062 = _2030;
              _2063 = _2031;
              _2064 = _2032;
            } else {
              _2062 = _1996;
              _2063 = _1997;
              _2064 = _1998;
            }
          } else {
            bool _2034 = (_1996 <= 0.0031308000907301903f);
            bool _2035 = (_1997 <= 0.0031308000907301903f);
            bool _2036 = (_1998 <= 0.0031308000907301903f);
            float _2037 = _1996 * 12.920000076293945f;
            float _2038 = _1997 * 12.920000076293945f;
            float _2039 = _1998 * 12.920000076293945f;
            float _2040 = abs(_1996);
            float _2041 = abs(_1997);
            float _2042 = abs(_1998);
            float _2043 = log2(_2040);
            float _2044 = log2(_2041);
            float _2045 = log2(_2042);
            float _2046 = _2043 * 0.4166666567325592f;
            float _2047 = _2044 * 0.4166666567325592f;
            float _2048 = _2045 * 0.4166666567325592f;
            float _2049 = exp2(_2046);
            float _2050 = exp2(_2047);
            float _2051 = exp2(_2048);
            float _2052 = _2049 * 1.0549999475479126f;
            float _2053 = _2050 * 1.0549999475479126f;
            float _2054 = _2051 * 1.0549999475479126f;
            float _2055 = _2052 + -0.054999999701976776f;
            float _2056 = _2053 + -0.054999999701976776f;
            float _2057 = _2054 + -0.054999999701976776f;
            float _2058 = select(_2034, _2037, _2055);
            float _2059 = select(_2035, _2038, _2056);
            float _2060 = select(_2036, _2039, _2057);
            _2062 = _2058;
            _2063 = _2059;
            _2064 = _2060;
          }
        } else {
          _2062 = _1996;
          _2063 = _1997;
          _2064 = _1998;
        }
        float _2065 = (COM_176[0].InputLutSettings_000) * _2062;
        float _2066 = (COM_176[0].InputLutSettings_000) * _2063;
        float _2067 = (COM_176[0].InputLutSettings_000) * _2064;
        float _2069 = _2065 + (COM_176[0].InputLutSettings_004);
        float _2070 = _2066 + (COM_176[0].InputLutSettings_004);
        float _2071 = _2067 + (COM_176[0].InputLutSettings_004);
        float4 _2073 = t0[0u].SampleLevel(s0, float3(_2069, _2070, _2071), 0.0f);
        bool _2077 = (_1975 == 0);
        if (!_2077) {
          bool _2079 = (_1975 == 1);
          if (!_2079) {
            bool _2081 = (_1975 == 2);
            if (_2081) {
              bool _2083 = (_2073.x > 0.1496579945087433f);
              bool _2084 = (_2073.y > 0.1496579945087433f);
              bool _2085 = (_2073.z > 0.1496579945087433f);
              float _2086 = _2073.x + -0.3855369985103607f;
              float _2087 = _2073.y + -0.3855369985103607f;
              float _2088 = _2073.z + -0.3855369985103607f;
              float _2089 = _2086 * 13.438764572143555f;
              float _2090 = _2087 * 13.438764572143555f;
              float _2091 = _2088 * 13.438764572143555f;
              float _2092 = exp2(_2089);
              float _2093 = exp2(_2090);
              float _2094 = exp2(_2091);
              float _2095 = _2092 + -2.0f;
              float _2096 = _2093 + -2.0f;
              float _2097 = _2094 + -2.0f;
              float _2098 = _2095 * 0.17999999225139618f;
              float _2099 = _2096 * 0.17999999225139618f;
              float _2100 = _2097 * 0.17999999225139618f;
              float _2101 = _2073.x + -0.09280899912118912f;
              float _2102 = _2073.y + -0.09280899912118912f;
              float _2103 = _2073.z + -0.09280899912118912f;
              float _2104 = _2101 * 0.1863010972738266f;
              float _2105 = _2102 * 0.1863010972738266f;
              float _2106 = _2103 * 0.1863010972738266f;
              float _2107 = select(_2083, _2098, _2104);
              float _2108 = select(_2084, _2099, _2105);
              float _2109 = select(_2085, _2100, _2106);
              _2139 = _2107;
              _2140 = _2108;
              _2141 = _2109;
            } else {
              _2139 = _2073.x;
              _2140 = _2073.y;
              _2141 = _2073.z;
            }
          } else {
            bool _2111 = (_2073.x <= 0.040449999272823334f);
            bool _2112 = (_2073.y <= 0.040449999272823334f);
            bool _2113 = (_2073.z <= 0.040449999272823334f);
            float _2114 = _2073.x * 0.07739938050508499f;
            float _2115 = _2073.y * 0.07739938050508499f;
            float _2116 = _2073.z * 0.07739938050508499f;
            float _2117 = _2073.x + 0.054999999701976776f;
            float _2118 = _2073.y + 0.054999999701976776f;
            float _2119 = _2073.z + 0.054999999701976776f;
            float _2120 = _2117 * 0.9478673338890076f;
            float _2121 = _2118 * 0.9478673338890076f;
            float _2122 = _2119 * 0.9478673338890076f;
            float _2123 = abs(_2120);
            float _2124 = abs(_2121);
            float _2125 = abs(_2122);
            float _2126 = log2(_2123);
            float _2127 = log2(_2124);
            float _2128 = log2(_2125);
            float _2129 = _2126 * 2.4000000953674316f;
            float _2130 = _2127 * 2.4000000953674316f;
            float _2131 = _2128 * 2.4000000953674316f;
            float _2132 = exp2(_2129);
            float _2133 = exp2(_2130);
            float _2134 = exp2(_2131);
            float _2135 = select(_2111, _2114, _2132);
            float _2136 = select(_2112, _2115, _2133);
            float _2137 = select(_2113, _2116, _2134);
            _2139 = _2135;
            _2140 = _2136;
            _2141 = _2137;
          }
        } else {
          _2139 = _2073.x;
          _2140 = _2073.y;
          _2141 = _2073.z;
        }
        float _2142 = _2139 / _1999;
        float _2143 = _2140 / _1999;
        float _2144 = _2141 / _1999;
        _2146 = _2142;
        _2147 = _2143;
        _2148 = _2144;
      } else {
        _2146 = _1956;
        _2147 = _1957;
        _2148 = _1958;
      }
      float _2151 = (COM_176[0].InputLutSettings_008) * _2146;
      float _2152 = (COM_176[0].InputLutSettings_008) * _2147;
      float _2153 = (COM_176[0].InputLutSettings_008) * _2148;
      bool _2156 = ((uint)COM_304 > (uint)1);
      if (_2156) {
        bool _2160 = ((COM_176[1].InputLutSettings_000) > 0.0f);
        if (_2160) {
          int _2164 = (COM_176[1].InputLutSettings_012) & 15;
          int _2165 = (uint)((int)(COM_176[1].InputLutSettings_012)) >> 4;
          int _2166 = _2165 & 15;
          bool _2167 = ((uint)_2164 < (uint)2);
          if (_2167) {
            float _2169 = max(_1956, _1957);
            float _2170 = max(_2169, _1958);
            float _2171 = max(_2170, 9.999999974752427e-07f);
            float _2172 = _2171 * 1.9047620296478271f;
            float _2173 = 5.809524059295654f - _2172;
            float _2174 = _2173 * _2171;
            float _2175 = _2174 + -0.42976200580596924f;
            float _2176 = _2175 * 0.25f;
            float _2177 = 1.0f - _2171;
            float _2178 = abs(_2177);
            bool _2179 = (_2178 < 0.5249999761581421f);
            float _2180 = saturate(_2171);
            float _2181 = select(_2179, _2176, _2180);
            float _2182 = _2181 / _2171;
            float _2183 = _2182 * _1956;
            float _2184 = _2182 * _1957;
            float _2185 = _2182 * _1958;
            _2187 = _2183;
            _2188 = _2184;
            _2189 = _2185;
            _2190 = _2182;
          } else {
            _2187 = _1956;
            _2188 = _1957;
            _2189 = _1958;
            _2190 = 1.0f;
          }
          bool _2191 = (_2164 == 0);
          if (!_2191) {
            bool _2193 = (_2164 == 1);
            if (!_2193) {
              bool _2195 = (_2164 == 2);
              if (_2195) {
                bool _2197 = (_2187 > 0.010591000318527222f);
                bool _2198 = (_2188 > 0.010591000318527222f);
                bool _2199 = (_2189 > 0.010591000318527222f);
                float _2200 = _2187 * 5.555555820465088f;
                float _2201 = _2188 * 5.555555820465088f;
                float _2202 = _2189 * 5.555555820465088f;
                float _2203 = _2200 + 0.052271999418735504f;
                float _2204 = _2201 + 0.052271999418735504f;
                float _2205 = _2202 + 0.052271999418735504f;
                float _2206 = log2(_2203);
                float _2207 = log2(_2204);
                float _2208 = log2(_2205);
                float _2209 = _2206 * 0.07441160827875137f;
                float _2210 = _2207 * 0.07441160827875137f;
                float _2211 = _2208 * 0.07441160827875137f;
                float _2212 = _2209 + 0.3855369985103607f;
                float _2213 = _2210 + 0.3855369985103607f;
                float _2214 = _2211 + 0.3855369985103607f;
                float _2215 = _2187 * 5.367654800415039f;
                float _2216 = _2188 * 5.367654800415039f;
                float _2217 = _2189 * 5.367654800415039f;
                float _2218 = _2215 + 0.09280899912118912f;
                float _2219 = _2216 + 0.09280899912118912f;
                float _2220 = _2217 + 0.09280899912118912f;
                float _2221 = select(_2197, _2212, _2218);
                float _2222 = select(_2198, _2213, _2219);
                float _2223 = select(_2199, _2214, _2220);
                _2253 = _2221;
                _2254 = _2222;
                _2255 = _2223;
              } else {
                _2253 = _2187;
                _2254 = _2188;
                _2255 = _2189;
              }
            } else {
              bool _2225 = (_2187 <= 0.0031308000907301903f);
              bool _2226 = (_2188 <= 0.0031308000907301903f);
              bool _2227 = (_2189 <= 0.0031308000907301903f);
              float _2228 = _2187 * 12.920000076293945f;
              float _2229 = _2188 * 12.920000076293945f;
              float _2230 = _2189 * 12.920000076293945f;
              float _2231 = abs(_2187);
              float _2232 = abs(_2188);
              float _2233 = abs(_2189);
              float _2234 = log2(_2231);
              float _2235 = log2(_2232);
              float _2236 = log2(_2233);
              float _2237 = _2234 * 0.4166666567325592f;
              float _2238 = _2235 * 0.4166666567325592f;
              float _2239 = _2236 * 0.4166666567325592f;
              float _2240 = exp2(_2237);
              float _2241 = exp2(_2238);
              float _2242 = exp2(_2239);
              float _2243 = _2240 * 1.0549999475479126f;
              float _2244 = _2241 * 1.0549999475479126f;
              float _2245 = _2242 * 1.0549999475479126f;
              float _2246 = _2243 + -0.054999999701976776f;
              float _2247 = _2244 + -0.054999999701976776f;
              float _2248 = _2245 + -0.054999999701976776f;
              float _2249 = select(_2225, _2228, _2246);
              float _2250 = select(_2226, _2229, _2247);
              float _2251 = select(_2227, _2230, _2248);
              _2253 = _2249;
              _2254 = _2250;
              _2255 = _2251;
            }
          } else {
            _2253 = _2187;
            _2254 = _2188;
            _2255 = _2189;
          }
          float _2256 = (COM_176[1].InputLutSettings_000) * _2253;
          float _2257 = (COM_176[1].InputLutSettings_000) * _2254;
          float _2258 = (COM_176[1].InputLutSettings_000) * _2255;
          float _2260 = _2256 + (COM_176[1].InputLutSettings_004);
          float _2261 = _2257 + (COM_176[1].InputLutSettings_004);
          float _2262 = _2258 + (COM_176[1].InputLutSettings_004);
          float4 _2264 = t0[1u].SampleLevel(s0, float3(_2260, _2261, _2262), 0.0f);
          bool _2268 = (_2166 == 0);
          if (!_2268) {
            bool _2270 = (_2166 == 1);
            if (!_2270) {
              bool _2272 = (_2166 == 2);
              if (_2272) {
                bool _2274 = (_2264.x > 0.1496579945087433f);
                bool _2275 = (_2264.y > 0.1496579945087433f);
                bool _2276 = (_2264.z > 0.1496579945087433f);
                float _2277 = _2264.x + -0.3855369985103607f;
                float _2278 = _2264.y + -0.3855369985103607f;
                float _2279 = _2264.z + -0.3855369985103607f;
                float _2280 = _2277 * 13.438764572143555f;
                float _2281 = _2278 * 13.438764572143555f;
                float _2282 = _2279 * 13.438764572143555f;
                float _2283 = exp2(_2280);
                float _2284 = exp2(_2281);
                float _2285 = exp2(_2282);
                float _2286 = _2283 + -2.0f;
                float _2287 = _2284 + -2.0f;
                float _2288 = _2285 + -2.0f;
                float _2289 = _2286 * 0.17999999225139618f;
                float _2290 = _2287 * 0.17999999225139618f;
                float _2291 = _2288 * 0.17999999225139618f;
                float _2292 = _2264.x + -0.09280899912118912f;
                float _2293 = _2264.y + -0.09280899912118912f;
                float _2294 = _2264.z + -0.09280899912118912f;
                float _2295 = _2292 * 0.1863010972738266f;
                float _2296 = _2293 * 0.1863010972738266f;
                float _2297 = _2294 * 0.1863010972738266f;
                float _2298 = select(_2274, _2289, _2295);
                float _2299 = select(_2275, _2290, _2296);
                float _2300 = select(_2276, _2291, _2297);
                _2330 = _2298;
                _2331 = _2299;
                _2332 = _2300;
              } else {
                _2330 = _2264.x;
                _2331 = _2264.y;
                _2332 = _2264.z;
              }
            } else {
              bool _2302 = (_2264.x <= 0.040449999272823334f);
              bool _2303 = (_2264.y <= 0.040449999272823334f);
              bool _2304 = (_2264.z <= 0.040449999272823334f);
              float _2305 = _2264.x * 0.07739938050508499f;
              float _2306 = _2264.y * 0.07739938050508499f;
              float _2307 = _2264.z * 0.07739938050508499f;
              float _2308 = _2264.x + 0.054999999701976776f;
              float _2309 = _2264.y + 0.054999999701976776f;
              float _2310 = _2264.z + 0.054999999701976776f;
              float _2311 = _2308 * 0.9478673338890076f;
              float _2312 = _2309 * 0.9478673338890076f;
              float _2313 = _2310 * 0.9478673338890076f;
              float _2314 = abs(_2311);
              float _2315 = abs(_2312);
              float _2316 = abs(_2313);
              float _2317 = log2(_2314);
              float _2318 = log2(_2315);
              float _2319 = log2(_2316);
              float _2320 = _2317 * 2.4000000953674316f;
              float _2321 = _2318 * 2.4000000953674316f;
              float _2322 = _2319 * 2.4000000953674316f;
              float _2323 = exp2(_2320);
              float _2324 = exp2(_2321);
              float _2325 = exp2(_2322);
              float _2326 = select(_2302, _2305, _2323);
              float _2327 = select(_2303, _2306, _2324);
              float _2328 = select(_2304, _2307, _2325);
              _2330 = _2326;
              _2331 = _2327;
              _2332 = _2328;
            }
          } else {
            _2330 = _2264.x;
            _2331 = _2264.y;
            _2332 = _2264.z;
          }
          float _2333 = _2330 / _2190;
          float _2334 = _2331 / _2190;
          float _2335 = _2332 / _2190;
          _2337 = _2333;
          _2338 = _2334;
          _2339 = _2335;
        } else {
          _2337 = _1956;
          _2338 = _1957;
          _2339 = _1958;
        }
        float _2342 = (COM_176[1].InputLutSettings_008) * _2337;
        float _2343 = (COM_176[1].InputLutSettings_008) * _2338;
        float _2344 = (COM_176[1].InputLutSettings_008) * _2339;
        float _2345 = _2342 + _2151;
        float _2346 = _2343 + _2152;
        float _2347 = _2344 + _2153;
        _2349 = _2345;
        _2350 = _2346;
        _2351 = _2347;
      } else {
        _2349 = _2151;
        _2350 = _2152;
        _2351 = _2153;
      }
      bool _2354 = ((uint)COM_304 > (uint)2);
      if (_2354) {
        bool _2358 = ((COM_176[2].InputLutSettings_000) > 0.0f);
        if (_2358) {
          int _2362 = (COM_176[2].InputLutSettings_012) & 15;
          int _2363 = (uint)((int)(COM_176[2].InputLutSettings_012)) >> 4;
          int _2364 = _2363 & 15;
          bool _2365 = ((uint)_2362 < (uint)2);
          if (_2365) {
            float _2367 = max(_1956, _1957);
            float _2368 = max(_2367, _1958);
            float _2369 = max(_2368, 9.999999974752427e-07f);
            float _2370 = _2369 * 1.9047620296478271f;
            float _2371 = 5.809524059295654f - _2370;
            float _2372 = _2371 * _2369;
            float _2373 = _2372 + -0.42976200580596924f;
            float _2374 = _2373 * 0.25f;
            float _2375 = 1.0f - _2369;
            float _2376 = abs(_2375);
            bool _2377 = (_2376 < 0.5249999761581421f);
            float _2378 = saturate(_2369);
            float _2379 = select(_2377, _2374, _2378);
            float _2380 = _2379 / _2369;
            float _2381 = _2380 * _1956;
            float _2382 = _2380 * _1957;
            float _2383 = _2380 * _1958;
            _2385 = _2381;
            _2386 = _2382;
            _2387 = _2383;
            _2388 = _2380;
          } else {
            _2385 = _1956;
            _2386 = _1957;
            _2387 = _1958;
            _2388 = 1.0f;
          }
          bool _2389 = (_2362 == 0);
          if (!_2389) {
            bool _2391 = (_2362 == 1);
            if (!_2391) {
              bool _2393 = (_2362 == 2);
              if (_2393) {
                bool _2395 = (_2385 > 0.010591000318527222f);
                bool _2396 = (_2386 > 0.010591000318527222f);
                bool _2397 = (_2387 > 0.010591000318527222f);
                float _2398 = _2385 * 5.555555820465088f;
                float _2399 = _2386 * 5.555555820465088f;
                float _2400 = _2387 * 5.555555820465088f;
                float _2401 = _2398 + 0.052271999418735504f;
                float _2402 = _2399 + 0.052271999418735504f;
                float _2403 = _2400 + 0.052271999418735504f;
                float _2404 = log2(_2401);
                float _2405 = log2(_2402);
                float _2406 = log2(_2403);
                float _2407 = _2404 * 0.07441160827875137f;
                float _2408 = _2405 * 0.07441160827875137f;
                float _2409 = _2406 * 0.07441160827875137f;
                float _2410 = _2407 + 0.3855369985103607f;
                float _2411 = _2408 + 0.3855369985103607f;
                float _2412 = _2409 + 0.3855369985103607f;
                float _2413 = _2385 * 5.367654800415039f;
                float _2414 = _2386 * 5.367654800415039f;
                float _2415 = _2387 * 5.367654800415039f;
                float _2416 = _2413 + 0.09280899912118912f;
                float _2417 = _2414 + 0.09280899912118912f;
                float _2418 = _2415 + 0.09280899912118912f;
                float _2419 = select(_2395, _2410, _2416);
                float _2420 = select(_2396, _2411, _2417);
                float _2421 = select(_2397, _2412, _2418);
                _2451 = _2419;
                _2452 = _2420;
                _2453 = _2421;
              } else {
                _2451 = _2385;
                _2452 = _2386;
                _2453 = _2387;
              }
            } else {
              bool _2423 = (_2385 <= 0.0031308000907301903f);
              bool _2424 = (_2386 <= 0.0031308000907301903f);
              bool _2425 = (_2387 <= 0.0031308000907301903f);
              float _2426 = _2385 * 12.920000076293945f;
              float _2427 = _2386 * 12.920000076293945f;
              float _2428 = _2387 * 12.920000076293945f;
              float _2429 = abs(_2385);
              float _2430 = abs(_2386);
              float _2431 = abs(_2387);
              float _2432 = log2(_2429);
              float _2433 = log2(_2430);
              float _2434 = log2(_2431);
              float _2435 = _2432 * 0.4166666567325592f;
              float _2436 = _2433 * 0.4166666567325592f;
              float _2437 = _2434 * 0.4166666567325592f;
              float _2438 = exp2(_2435);
              float _2439 = exp2(_2436);
              float _2440 = exp2(_2437);
              float _2441 = _2438 * 1.0549999475479126f;
              float _2442 = _2439 * 1.0549999475479126f;
              float _2443 = _2440 * 1.0549999475479126f;
              float _2444 = _2441 + -0.054999999701976776f;
              float _2445 = _2442 + -0.054999999701976776f;
              float _2446 = _2443 + -0.054999999701976776f;
              float _2447 = select(_2423, _2426, _2444);
              float _2448 = select(_2424, _2427, _2445);
              float _2449 = select(_2425, _2428, _2446);
              _2451 = _2447;
              _2452 = _2448;
              _2453 = _2449;
            }
          } else {
            _2451 = _2385;
            _2452 = _2386;
            _2453 = _2387;
          }
          float _2454 = (COM_176[2].InputLutSettings_000) * _2451;
          float _2455 = (COM_176[2].InputLutSettings_000) * _2452;
          float _2456 = (COM_176[2].InputLutSettings_000) * _2453;
          float _2458 = _2454 + (COM_176[2].InputLutSettings_004);
          float _2459 = _2455 + (COM_176[2].InputLutSettings_004);
          float _2460 = _2456 + (COM_176[2].InputLutSettings_004);
          float4 _2462 = t0[2u].SampleLevel(s0, float3(_2458, _2459, _2460), 0.0f);
          bool _2466 = (_2364 == 0);
          if (!_2466) {
            bool _2468 = (_2364 == 1);
            if (!_2468) {
              bool _2470 = (_2364 == 2);
              if (_2470) {
                bool _2472 = (_2462.x > 0.1496579945087433f);
                bool _2473 = (_2462.y > 0.1496579945087433f);
                bool _2474 = (_2462.z > 0.1496579945087433f);
                float _2475 = _2462.x + -0.3855369985103607f;
                float _2476 = _2462.y + -0.3855369985103607f;
                float _2477 = _2462.z + -0.3855369985103607f;
                float _2478 = _2475 * 13.438764572143555f;
                float _2479 = _2476 * 13.438764572143555f;
                float _2480 = _2477 * 13.438764572143555f;
                float _2481 = exp2(_2478);
                float _2482 = exp2(_2479);
                float _2483 = exp2(_2480);
                float _2484 = _2481 + -2.0f;
                float _2485 = _2482 + -2.0f;
                float _2486 = _2483 + -2.0f;
                float _2487 = _2484 * 0.17999999225139618f;
                float _2488 = _2485 * 0.17999999225139618f;
                float _2489 = _2486 * 0.17999999225139618f;
                float _2490 = _2462.x + -0.09280899912118912f;
                float _2491 = _2462.y + -0.09280899912118912f;
                float _2492 = _2462.z + -0.09280899912118912f;
                float _2493 = _2490 * 0.1863010972738266f;
                float _2494 = _2491 * 0.1863010972738266f;
                float _2495 = _2492 * 0.1863010972738266f;
                float _2496 = select(_2472, _2487, _2493);
                float _2497 = select(_2473, _2488, _2494);
                float _2498 = select(_2474, _2489, _2495);
                _2528 = _2496;
                _2529 = _2497;
                _2530 = _2498;
              } else {
                _2528 = _2462.x;
                _2529 = _2462.y;
                _2530 = _2462.z;
              }
            } else {
              bool _2500 = (_2462.x <= 0.040449999272823334f);
              bool _2501 = (_2462.y <= 0.040449999272823334f);
              bool _2502 = (_2462.z <= 0.040449999272823334f);
              float _2503 = _2462.x * 0.07739938050508499f;
              float _2504 = _2462.y * 0.07739938050508499f;
              float _2505 = _2462.z * 0.07739938050508499f;
              float _2506 = _2462.x + 0.054999999701976776f;
              float _2507 = _2462.y + 0.054999999701976776f;
              float _2508 = _2462.z + 0.054999999701976776f;
              float _2509 = _2506 * 0.9478673338890076f;
              float _2510 = _2507 * 0.9478673338890076f;
              float _2511 = _2508 * 0.9478673338890076f;
              float _2512 = abs(_2509);
              float _2513 = abs(_2510);
              float _2514 = abs(_2511);
              float _2515 = log2(_2512);
              float _2516 = log2(_2513);
              float _2517 = log2(_2514);
              float _2518 = _2515 * 2.4000000953674316f;
              float _2519 = _2516 * 2.4000000953674316f;
              float _2520 = _2517 * 2.4000000953674316f;
              float _2521 = exp2(_2518);
              float _2522 = exp2(_2519);
              float _2523 = exp2(_2520);
              float _2524 = select(_2500, _2503, _2521);
              float _2525 = select(_2501, _2504, _2522);
              float _2526 = select(_2502, _2505, _2523);
              _2528 = _2524;
              _2529 = _2525;
              _2530 = _2526;
            }
          } else {
            _2528 = _2462.x;
            _2529 = _2462.y;
            _2530 = _2462.z;
          }
          float _2531 = _2528 / _2388;
          float _2532 = _2529 / _2388;
          float _2533 = _2530 / _2388;
          _2535 = _2531;
          _2536 = _2532;
          _2537 = _2533;
        } else {
          _2535 = _1956;
          _2536 = _1957;
          _2537 = _1958;
        }
        float _2540 = (COM_176[2].InputLutSettings_008) * _2535;
        float _2541 = (COM_176[2].InputLutSettings_008) * _2536;
        float _2542 = (COM_176[2].InputLutSettings_008) * _2537;
        float _2543 = _2540 + _2349;
        float _2544 = _2541 + _2350;
        float _2545 = _2542 + _2351;
        _2547 = _2543;
        _2548 = _2544;
        _2549 = _2545;
      } else {
        _2547 = _2349;
        _2548 = _2350;
        _2549 = _2351;
      }
      bool _2552 = ((uint)COM_304 > (uint)3);
      if (_2552) {
        bool _2556 = ((COM_176[3].InputLutSettings_000) > 0.0f);
        if (_2556) {
          int _2560 = (COM_176[3].InputLutSettings_012) & 15;
          int _2561 = (uint)((int)(COM_176[3].InputLutSettings_012)) >> 4;
          int _2562 = _2561 & 15;
          bool _2563 = ((uint)_2560 < (uint)2);
          if (_2563) {
            float _2565 = max(_1956, _1957);
            float _2566 = max(_2565, _1958);
            float _2567 = max(_2566, 9.999999974752427e-07f);
            float _2568 = _2567 * 1.9047620296478271f;
            float _2569 = 5.809524059295654f - _2568;
            float _2570 = _2569 * _2567;
            float _2571 = _2570 + -0.42976200580596924f;
            float _2572 = _2571 * 0.25f;
            float _2573 = 1.0f - _2567;
            float _2574 = abs(_2573);
            bool _2575 = (_2574 < 0.5249999761581421f);
            float _2576 = saturate(_2567);
            float _2577 = select(_2575, _2572, _2576);
            float _2578 = _2577 / _2567;
            float _2579 = _2578 * _1956;
            float _2580 = _2578 * _1957;
            float _2581 = _2578 * _1958;
            _2583 = _2579;
            _2584 = _2580;
            _2585 = _2581;
            _2586 = _2578;
          } else {
            _2583 = _1956;
            _2584 = _1957;
            _2585 = _1958;
            _2586 = 1.0f;
          }
          bool _2587 = (_2560 == 0);
          if (!_2587) {
            bool _2589 = (_2560 == 1);
            if (!_2589) {
              bool _2591 = (_2560 == 2);
              if (_2591) {
                bool _2593 = (_2583 > 0.010591000318527222f);
                bool _2594 = (_2584 > 0.010591000318527222f);
                bool _2595 = (_2585 > 0.010591000318527222f);
                float _2596 = _2583 * 5.555555820465088f;
                float _2597 = _2584 * 5.555555820465088f;
                float _2598 = _2585 * 5.555555820465088f;
                float _2599 = _2596 + 0.052271999418735504f;
                float _2600 = _2597 + 0.052271999418735504f;
                float _2601 = _2598 + 0.052271999418735504f;
                float _2602 = log2(_2599);
                float _2603 = log2(_2600);
                float _2604 = log2(_2601);
                float _2605 = _2602 * 0.07441160827875137f;
                float _2606 = _2603 * 0.07441160827875137f;
                float _2607 = _2604 * 0.07441160827875137f;
                float _2608 = _2605 + 0.3855369985103607f;
                float _2609 = _2606 + 0.3855369985103607f;
                float _2610 = _2607 + 0.3855369985103607f;
                float _2611 = _2583 * 5.367654800415039f;
                float _2612 = _2584 * 5.367654800415039f;
                float _2613 = _2585 * 5.367654800415039f;
                float _2614 = _2611 + 0.09280899912118912f;
                float _2615 = _2612 + 0.09280899912118912f;
                float _2616 = _2613 + 0.09280899912118912f;
                float _2617 = select(_2593, _2608, _2614);
                float _2618 = select(_2594, _2609, _2615);
                float _2619 = select(_2595, _2610, _2616);
                _2649 = _2617;
                _2650 = _2618;
                _2651 = _2619;
              } else {
                _2649 = _2583;
                _2650 = _2584;
                _2651 = _2585;
              }
            } else {
              bool _2621 = (_2583 <= 0.0031308000907301903f);
              bool _2622 = (_2584 <= 0.0031308000907301903f);
              bool _2623 = (_2585 <= 0.0031308000907301903f);
              float _2624 = _2583 * 12.920000076293945f;
              float _2625 = _2584 * 12.920000076293945f;
              float _2626 = _2585 * 12.920000076293945f;
              float _2627 = abs(_2583);
              float _2628 = abs(_2584);
              float _2629 = abs(_2585);
              float _2630 = log2(_2627);
              float _2631 = log2(_2628);
              float _2632 = log2(_2629);
              float _2633 = _2630 * 0.4166666567325592f;
              float _2634 = _2631 * 0.4166666567325592f;
              float _2635 = _2632 * 0.4166666567325592f;
              float _2636 = exp2(_2633);
              float _2637 = exp2(_2634);
              float _2638 = exp2(_2635);
              float _2639 = _2636 * 1.0549999475479126f;
              float _2640 = _2637 * 1.0549999475479126f;
              float _2641 = _2638 * 1.0549999475479126f;
              float _2642 = _2639 + -0.054999999701976776f;
              float _2643 = _2640 + -0.054999999701976776f;
              float _2644 = _2641 + -0.054999999701976776f;
              float _2645 = select(_2621, _2624, _2642);
              float _2646 = select(_2622, _2625, _2643);
              float _2647 = select(_2623, _2626, _2644);
              _2649 = _2645;
              _2650 = _2646;
              _2651 = _2647;
            }
          } else {
            _2649 = _2583;
            _2650 = _2584;
            _2651 = _2585;
          }
          float _2652 = (COM_176[3].InputLutSettings_000) * _2649;
          float _2653 = (COM_176[3].InputLutSettings_000) * _2650;
          float _2654 = (COM_176[3].InputLutSettings_000) * _2651;
          float _2656 = _2652 + (COM_176[3].InputLutSettings_004);
          float _2657 = _2653 + (COM_176[3].InputLutSettings_004);
          float _2658 = _2654 + (COM_176[3].InputLutSettings_004);
          float4 _2660 = t0[3u].SampleLevel(s0, float3(_2656, _2657, _2658), 0.0f);
          bool _2664 = (_2562 == 0);
          if (!_2664) {
            bool _2666 = (_2562 == 1);
            if (!_2666) {
              bool _2668 = (_2562 == 2);
              if (_2668) {
                bool _2670 = (_2660.x > 0.1496579945087433f);
                bool _2671 = (_2660.y > 0.1496579945087433f);
                bool _2672 = (_2660.z > 0.1496579945087433f);
                float _2673 = _2660.x + -0.3855369985103607f;
                float _2674 = _2660.y + -0.3855369985103607f;
                float _2675 = _2660.z + -0.3855369985103607f;
                float _2676 = _2673 * 13.438764572143555f;
                float _2677 = _2674 * 13.438764572143555f;
                float _2678 = _2675 * 13.438764572143555f;
                float _2679 = exp2(_2676);
                float _2680 = exp2(_2677);
                float _2681 = exp2(_2678);
                float _2682 = _2679 + -2.0f;
                float _2683 = _2680 + -2.0f;
                float _2684 = _2681 + -2.0f;
                float _2685 = _2682 * 0.17999999225139618f;
                float _2686 = _2683 * 0.17999999225139618f;
                float _2687 = _2684 * 0.17999999225139618f;
                float _2688 = _2660.x + -0.09280899912118912f;
                float _2689 = _2660.y + -0.09280899912118912f;
                float _2690 = _2660.z + -0.09280899912118912f;
                float _2691 = _2688 * 0.1863010972738266f;
                float _2692 = _2689 * 0.1863010972738266f;
                float _2693 = _2690 * 0.1863010972738266f;
                float _2694 = select(_2670, _2685, _2691);
                float _2695 = select(_2671, _2686, _2692);
                float _2696 = select(_2672, _2687, _2693);
                _2726 = _2694;
                _2727 = _2695;
                _2728 = _2696;
              } else {
                _2726 = _2660.x;
                _2727 = _2660.y;
                _2728 = _2660.z;
              }
            } else {
              bool _2698 = (_2660.x <= 0.040449999272823334f);
              bool _2699 = (_2660.y <= 0.040449999272823334f);
              bool _2700 = (_2660.z <= 0.040449999272823334f);
              float _2701 = _2660.x * 0.07739938050508499f;
              float _2702 = _2660.y * 0.07739938050508499f;
              float _2703 = _2660.z * 0.07739938050508499f;
              float _2704 = _2660.x + 0.054999999701976776f;
              float _2705 = _2660.y + 0.054999999701976776f;
              float _2706 = _2660.z + 0.054999999701976776f;
              float _2707 = _2704 * 0.9478673338890076f;
              float _2708 = _2705 * 0.9478673338890076f;
              float _2709 = _2706 * 0.9478673338890076f;
              float _2710 = abs(_2707);
              float _2711 = abs(_2708);
              float _2712 = abs(_2709);
              float _2713 = log2(_2710);
              float _2714 = log2(_2711);
              float _2715 = log2(_2712);
              float _2716 = _2713 * 2.4000000953674316f;
              float _2717 = _2714 * 2.4000000953674316f;
              float _2718 = _2715 * 2.4000000953674316f;
              float _2719 = exp2(_2716);
              float _2720 = exp2(_2717);
              float _2721 = exp2(_2718);
              float _2722 = select(_2698, _2701, _2719);
              float _2723 = select(_2699, _2702, _2720);
              float _2724 = select(_2700, _2703, _2721);
              _2726 = _2722;
              _2727 = _2723;
              _2728 = _2724;
            }
          } else {
            _2726 = _2660.x;
            _2727 = _2660.y;
            _2728 = _2660.z;
          }
          float _2729 = _2726 / _2586;
          float _2730 = _2727 / _2586;
          float _2731 = _2728 / _2586;
          _2733 = _2729;
          _2734 = _2730;
          _2735 = _2731;
        } else {
          _2733 = _1956;
          _2734 = _1957;
          _2735 = _1958;
        }
        float _2738 = (COM_176[3].InputLutSettings_008) * _2733;
        float _2739 = (COM_176[3].InputLutSettings_008) * _2734;
        float _2740 = (COM_176[3].InputLutSettings_008) * _2735;
        float _2741 = _2738 + _2547;
        float _2742 = _2739 + _2548;
        float _2743 = _2740 + _2549;
        _2745 = _2741;
        _2746 = _2742;
        _2747 = _2743;
      } else {
        _2745 = _2547;
        _2746 = _2548;
        _2747 = _2549;
      }
      bool _2750 = ((uint)COM_304 > (uint)4);
      if (_2750) {
        bool _2754 = ((COM_176[4].InputLutSettings_000) > 0.0f);
        if (_2754) {
          int _2758 = (COM_176[4].InputLutSettings_012) & 15;
          int _2759 = (uint)((int)(COM_176[4].InputLutSettings_012)) >> 4;
          int _2760 = _2759 & 15;
          bool _2761 = ((uint)_2758 < (uint)2);
          if (_2761) {
            float _2763 = max(_1956, _1957);
            float _2764 = max(_2763, _1958);
            float _2765 = max(_2764, 9.999999974752427e-07f);
            float _2766 = _2765 * 1.9047620296478271f;
            float _2767 = 5.809524059295654f - _2766;
            float _2768 = _2767 * _2765;
            float _2769 = _2768 + -0.42976200580596924f;
            float _2770 = _2769 * 0.25f;
            float _2771 = 1.0f - _2765;
            float _2772 = abs(_2771);
            bool _2773 = (_2772 < 0.5249999761581421f);
            float _2774 = saturate(_2765);
            float _2775 = select(_2773, _2770, _2774);
            float _2776 = _2775 / _2765;
            float _2777 = _2776 * _1956;
            float _2778 = _2776 * _1957;
            float _2779 = _2776 * _1958;
            _2781 = _2777;
            _2782 = _2778;
            _2783 = _2779;
            _2784 = _2776;
          } else {
            _2781 = _1956;
            _2782 = _1957;
            _2783 = _1958;
            _2784 = 1.0f;
          }
          bool _2785 = (_2758 == 0);
          if (!_2785) {
            bool _2787 = (_2758 == 1);
            if (!_2787) {
              bool _2789 = (_2758 == 2);
              if (_2789) {
                bool _2791 = (_2781 > 0.010591000318527222f);
                bool _2792 = (_2782 > 0.010591000318527222f);
                bool _2793 = (_2783 > 0.010591000318527222f);
                float _2794 = _2781 * 5.555555820465088f;
                float _2795 = _2782 * 5.555555820465088f;
                float _2796 = _2783 * 5.555555820465088f;
                float _2797 = _2794 + 0.052271999418735504f;
                float _2798 = _2795 + 0.052271999418735504f;
                float _2799 = _2796 + 0.052271999418735504f;
                float _2800 = log2(_2797);
                float _2801 = log2(_2798);
                float _2802 = log2(_2799);
                float _2803 = _2800 * 0.07441160827875137f;
                float _2804 = _2801 * 0.07441160827875137f;
                float _2805 = _2802 * 0.07441160827875137f;
                float _2806 = _2803 + 0.3855369985103607f;
                float _2807 = _2804 + 0.3855369985103607f;
                float _2808 = _2805 + 0.3855369985103607f;
                float _2809 = _2781 * 5.367654800415039f;
                float _2810 = _2782 * 5.367654800415039f;
                float _2811 = _2783 * 5.367654800415039f;
                float _2812 = _2809 + 0.09280899912118912f;
                float _2813 = _2810 + 0.09280899912118912f;
                float _2814 = _2811 + 0.09280899912118912f;
                float _2815 = select(_2791, _2806, _2812);
                float _2816 = select(_2792, _2807, _2813);
                float _2817 = select(_2793, _2808, _2814);
                _2847 = _2815;
                _2848 = _2816;
                _2849 = _2817;
              } else {
                _2847 = _2781;
                _2848 = _2782;
                _2849 = _2783;
              }
            } else {
              bool _2819 = (_2781 <= 0.0031308000907301903f);
              bool _2820 = (_2782 <= 0.0031308000907301903f);
              bool _2821 = (_2783 <= 0.0031308000907301903f);
              float _2822 = _2781 * 12.920000076293945f;
              float _2823 = _2782 * 12.920000076293945f;
              float _2824 = _2783 * 12.920000076293945f;
              float _2825 = abs(_2781);
              float _2826 = abs(_2782);
              float _2827 = abs(_2783);
              float _2828 = log2(_2825);
              float _2829 = log2(_2826);
              float _2830 = log2(_2827);
              float _2831 = _2828 * 0.4166666567325592f;
              float _2832 = _2829 * 0.4166666567325592f;
              float _2833 = _2830 * 0.4166666567325592f;
              float _2834 = exp2(_2831);
              float _2835 = exp2(_2832);
              float _2836 = exp2(_2833);
              float _2837 = _2834 * 1.0549999475479126f;
              float _2838 = _2835 * 1.0549999475479126f;
              float _2839 = _2836 * 1.0549999475479126f;
              float _2840 = _2837 + -0.054999999701976776f;
              float _2841 = _2838 + -0.054999999701976776f;
              float _2842 = _2839 + -0.054999999701976776f;
              float _2843 = select(_2819, _2822, _2840);
              float _2844 = select(_2820, _2823, _2841);
              float _2845 = select(_2821, _2824, _2842);
              _2847 = _2843;
              _2848 = _2844;
              _2849 = _2845;
            }
          } else {
            _2847 = _2781;
            _2848 = _2782;
            _2849 = _2783;
          }
          float _2850 = (COM_176[4].InputLutSettings_000) * _2847;
          float _2851 = (COM_176[4].InputLutSettings_000) * _2848;
          float _2852 = (COM_176[4].InputLutSettings_000) * _2849;
          float _2854 = _2850 + (COM_176[4].InputLutSettings_004);
          float _2855 = _2851 + (COM_176[4].InputLutSettings_004);
          float _2856 = _2852 + (COM_176[4].InputLutSettings_004);
          float4 _2858 = t0[4u].SampleLevel(s0, float3(_2854, _2855, _2856), 0.0f);
          bool _2862 = (_2760 == 0);
          if (!_2862) {
            bool _2864 = (_2760 == 1);
            if (!_2864) {
              bool _2866 = (_2760 == 2);
              if (_2866) {
                bool _2868 = (_2858.x > 0.1496579945087433f);
                bool _2869 = (_2858.y > 0.1496579945087433f);
                bool _2870 = (_2858.z > 0.1496579945087433f);
                float _2871 = _2858.x + -0.3855369985103607f;
                float _2872 = _2858.y + -0.3855369985103607f;
                float _2873 = _2858.z + -0.3855369985103607f;
                float _2874 = _2871 * 13.438764572143555f;
                float _2875 = _2872 * 13.438764572143555f;
                float _2876 = _2873 * 13.438764572143555f;
                float _2877 = exp2(_2874);
                float _2878 = exp2(_2875);
                float _2879 = exp2(_2876);
                float _2880 = _2877 + -2.0f;
                float _2881 = _2878 + -2.0f;
                float _2882 = _2879 + -2.0f;
                float _2883 = _2880 * 0.17999999225139618f;
                float _2884 = _2881 * 0.17999999225139618f;
                float _2885 = _2882 * 0.17999999225139618f;
                float _2886 = _2858.x + -0.09280899912118912f;
                float _2887 = _2858.y + -0.09280899912118912f;
                float _2888 = _2858.z + -0.09280899912118912f;
                float _2889 = _2886 * 0.1863010972738266f;
                float _2890 = _2887 * 0.1863010972738266f;
                float _2891 = _2888 * 0.1863010972738266f;
                float _2892 = select(_2868, _2883, _2889);
                float _2893 = select(_2869, _2884, _2890);
                float _2894 = select(_2870, _2885, _2891);
                _2924 = _2892;
                _2925 = _2893;
                _2926 = _2894;
              } else {
                _2924 = _2858.x;
                _2925 = _2858.y;
                _2926 = _2858.z;
              }
            } else {
              bool _2896 = (_2858.x <= 0.040449999272823334f);
              bool _2897 = (_2858.y <= 0.040449999272823334f);
              bool _2898 = (_2858.z <= 0.040449999272823334f);
              float _2899 = _2858.x * 0.07739938050508499f;
              float _2900 = _2858.y * 0.07739938050508499f;
              float _2901 = _2858.z * 0.07739938050508499f;
              float _2902 = _2858.x + 0.054999999701976776f;
              float _2903 = _2858.y + 0.054999999701976776f;
              float _2904 = _2858.z + 0.054999999701976776f;
              float _2905 = _2902 * 0.9478673338890076f;
              float _2906 = _2903 * 0.9478673338890076f;
              float _2907 = _2904 * 0.9478673338890076f;
              float _2908 = abs(_2905);
              float _2909 = abs(_2906);
              float _2910 = abs(_2907);
              float _2911 = log2(_2908);
              float _2912 = log2(_2909);
              float _2913 = log2(_2910);
              float _2914 = _2911 * 2.4000000953674316f;
              float _2915 = _2912 * 2.4000000953674316f;
              float _2916 = _2913 * 2.4000000953674316f;
              float _2917 = exp2(_2914);
              float _2918 = exp2(_2915);
              float _2919 = exp2(_2916);
              float _2920 = select(_2896, _2899, _2917);
              float _2921 = select(_2897, _2900, _2918);
              float _2922 = select(_2898, _2901, _2919);
              _2924 = _2920;
              _2925 = _2921;
              _2926 = _2922;
            }
          } else {
            _2924 = _2858.x;
            _2925 = _2858.y;
            _2926 = _2858.z;
          }
          float _2927 = _2924 / _2784;
          float _2928 = _2925 / _2784;
          float _2929 = _2926 / _2784;
          _2931 = _2927;
          _2932 = _2928;
          _2933 = _2929;
        } else {
          _2931 = _1956;
          _2932 = _1957;
          _2933 = _1958;
        }
        float _2936 = (COM_176[4].InputLutSettings_008) * _2931;
        float _2937 = (COM_176[4].InputLutSettings_008) * _2932;
        float _2938 = (COM_176[4].InputLutSettings_008) * _2933;
        float _2939 = _2936 + _2745;
        float _2940 = _2937 + _2746;
        float _2941 = _2938 + _2747;
        _2943 = _2939;
        _2944 = _2940;
        _2945 = _2941;
      } else {
        _2943 = _2745;
        _2944 = _2746;
        _2945 = _2747;
      }
      bool _2948 = ((uint)COM_304 > (uint)5);
      if (_2948) {
        bool _2952 = ((COM_176[5].InputLutSettings_000) > 0.0f);
        if (_2952) {
          int _2956 = (COM_176[5].InputLutSettings_012) & 15;
          int _2957 = (uint)((int)(COM_176[5].InputLutSettings_012)) >> 4;
          int _2958 = _2957 & 15;
          bool _2959 = ((uint)_2956 < (uint)2);
          if (_2959) {
            float _2961 = max(_1956, _1957);
            float _2962 = max(_2961, _1958);
            float _2963 = max(_2962, 9.999999974752427e-07f);
            float _2964 = _2963 * 1.9047620296478271f;
            float _2965 = 5.809524059295654f - _2964;
            float _2966 = _2965 * _2963;
            float _2967 = _2966 + -0.42976200580596924f;
            float _2968 = _2967 * 0.25f;
            float _2969 = 1.0f - _2963;
            float _2970 = abs(_2969);
            bool _2971 = (_2970 < 0.5249999761581421f);
            float _2972 = saturate(_2963);
            float _2973 = select(_2971, _2968, _2972);
            float _2974 = _2973 / _2963;
            float _2975 = _2974 * _1956;
            float _2976 = _2974 * _1957;
            float _2977 = _2974 * _1958;
            _2979 = _2975;
            _2980 = _2976;
            _2981 = _2977;
            _2982 = _2974;
          } else {
            _2979 = _1956;
            _2980 = _1957;
            _2981 = _1958;
            _2982 = 1.0f;
          }
          bool _2983 = (_2956 == 0);
          if (!_2983) {
            bool _2985 = (_2956 == 1);
            if (!_2985) {
              bool _2987 = (_2956 == 2);
              if (_2987) {
                bool _2989 = (_2979 > 0.010591000318527222f);
                bool _2990 = (_2980 > 0.010591000318527222f);
                bool _2991 = (_2981 > 0.010591000318527222f);
                float _2992 = _2979 * 5.555555820465088f;
                float _2993 = _2980 * 5.555555820465088f;
                float _2994 = _2981 * 5.555555820465088f;
                float _2995 = _2992 + 0.052271999418735504f;
                float _2996 = _2993 + 0.052271999418735504f;
                float _2997 = _2994 + 0.052271999418735504f;
                float _2998 = log2(_2995);
                float _2999 = log2(_2996);
                float _3000 = log2(_2997);
                float _3001 = _2998 * 0.07441160827875137f;
                float _3002 = _2999 * 0.07441160827875137f;
                float _3003 = _3000 * 0.07441160827875137f;
                float _3004 = _3001 + 0.3855369985103607f;
                float _3005 = _3002 + 0.3855369985103607f;
                float _3006 = _3003 + 0.3855369985103607f;
                float _3007 = _2979 * 5.367654800415039f;
                float _3008 = _2980 * 5.367654800415039f;
                float _3009 = _2981 * 5.367654800415039f;
                float _3010 = _3007 + 0.09280899912118912f;
                float _3011 = _3008 + 0.09280899912118912f;
                float _3012 = _3009 + 0.09280899912118912f;
                float _3013 = select(_2989, _3004, _3010);
                float _3014 = select(_2990, _3005, _3011);
                float _3015 = select(_2991, _3006, _3012);
                _3045 = _3013;
                _3046 = _3014;
                _3047 = _3015;
              } else {
                _3045 = _2979;
                _3046 = _2980;
                _3047 = _2981;
              }
            } else {
              bool _3017 = (_2979 <= 0.0031308000907301903f);
              bool _3018 = (_2980 <= 0.0031308000907301903f);
              bool _3019 = (_2981 <= 0.0031308000907301903f);
              float _3020 = _2979 * 12.920000076293945f;
              float _3021 = _2980 * 12.920000076293945f;
              float _3022 = _2981 * 12.920000076293945f;
              float _3023 = abs(_2979);
              float _3024 = abs(_2980);
              float _3025 = abs(_2981);
              float _3026 = log2(_3023);
              float _3027 = log2(_3024);
              float _3028 = log2(_3025);
              float _3029 = _3026 * 0.4166666567325592f;
              float _3030 = _3027 * 0.4166666567325592f;
              float _3031 = _3028 * 0.4166666567325592f;
              float _3032 = exp2(_3029);
              float _3033 = exp2(_3030);
              float _3034 = exp2(_3031);
              float _3035 = _3032 * 1.0549999475479126f;
              float _3036 = _3033 * 1.0549999475479126f;
              float _3037 = _3034 * 1.0549999475479126f;
              float _3038 = _3035 + -0.054999999701976776f;
              float _3039 = _3036 + -0.054999999701976776f;
              float _3040 = _3037 + -0.054999999701976776f;
              float _3041 = select(_3017, _3020, _3038);
              float _3042 = select(_3018, _3021, _3039);
              float _3043 = select(_3019, _3022, _3040);
              _3045 = _3041;
              _3046 = _3042;
              _3047 = _3043;
            }
          } else {
            _3045 = _2979;
            _3046 = _2980;
            _3047 = _2981;
          }
          float _3048 = (COM_176[5].InputLutSettings_000) * _3045;
          float _3049 = (COM_176[5].InputLutSettings_000) * _3046;
          float _3050 = (COM_176[5].InputLutSettings_000) * _3047;
          float _3052 = _3048 + (COM_176[5].InputLutSettings_004);
          float _3053 = _3049 + (COM_176[5].InputLutSettings_004);
          float _3054 = _3050 + (COM_176[5].InputLutSettings_004);
          float4 _3056 = t0[5u].SampleLevel(s0, float3(_3052, _3053, _3054), 0.0f);
          bool _3060 = (_2958 == 0);
          if (!_3060) {
            bool _3062 = (_2958 == 1);
            if (!_3062) {
              bool _3064 = (_2958 == 2);
              if (_3064) {
                bool _3066 = (_3056.x > 0.1496579945087433f);
                bool _3067 = (_3056.y > 0.1496579945087433f);
                bool _3068 = (_3056.z > 0.1496579945087433f);
                float _3069 = _3056.x + -0.3855369985103607f;
                float _3070 = _3056.y + -0.3855369985103607f;
                float _3071 = _3056.z + -0.3855369985103607f;
                float _3072 = _3069 * 13.438764572143555f;
                float _3073 = _3070 * 13.438764572143555f;
                float _3074 = _3071 * 13.438764572143555f;
                float _3075 = exp2(_3072);
                float _3076 = exp2(_3073);
                float _3077 = exp2(_3074);
                float _3078 = _3075 + -2.0f;
                float _3079 = _3076 + -2.0f;
                float _3080 = _3077 + -2.0f;
                float _3081 = _3078 * 0.17999999225139618f;
                float _3082 = _3079 * 0.17999999225139618f;
                float _3083 = _3080 * 0.17999999225139618f;
                float _3084 = _3056.x + -0.09280899912118912f;
                float _3085 = _3056.y + -0.09280899912118912f;
                float _3086 = _3056.z + -0.09280899912118912f;
                float _3087 = _3084 * 0.1863010972738266f;
                float _3088 = _3085 * 0.1863010972738266f;
                float _3089 = _3086 * 0.1863010972738266f;
                float _3090 = select(_3066, _3081, _3087);
                float _3091 = select(_3067, _3082, _3088);
                float _3092 = select(_3068, _3083, _3089);
                _3122 = _3090;
                _3123 = _3091;
                _3124 = _3092;
              } else {
                _3122 = _3056.x;
                _3123 = _3056.y;
                _3124 = _3056.z;
              }
            } else {
              bool _3094 = (_3056.x <= 0.040449999272823334f);
              bool _3095 = (_3056.y <= 0.040449999272823334f);
              bool _3096 = (_3056.z <= 0.040449999272823334f);
              float _3097 = _3056.x * 0.07739938050508499f;
              float _3098 = _3056.y * 0.07739938050508499f;
              float _3099 = _3056.z * 0.07739938050508499f;
              float _3100 = _3056.x + 0.054999999701976776f;
              float _3101 = _3056.y + 0.054999999701976776f;
              float _3102 = _3056.z + 0.054999999701976776f;
              float _3103 = _3100 * 0.9478673338890076f;
              float _3104 = _3101 * 0.9478673338890076f;
              float _3105 = _3102 * 0.9478673338890076f;
              float _3106 = abs(_3103);
              float _3107 = abs(_3104);
              float _3108 = abs(_3105);
              float _3109 = log2(_3106);
              float _3110 = log2(_3107);
              float _3111 = log2(_3108);
              float _3112 = _3109 * 2.4000000953674316f;
              float _3113 = _3110 * 2.4000000953674316f;
              float _3114 = _3111 * 2.4000000953674316f;
              float _3115 = exp2(_3112);
              float _3116 = exp2(_3113);
              float _3117 = exp2(_3114);
              float _3118 = select(_3094, _3097, _3115);
              float _3119 = select(_3095, _3098, _3116);
              float _3120 = select(_3096, _3099, _3117);
              _3122 = _3118;
              _3123 = _3119;
              _3124 = _3120;
            }
          } else {
            _3122 = _3056.x;
            _3123 = _3056.y;
            _3124 = _3056.z;
          }
          float _3125 = _3122 / _2982;
          float _3126 = _3123 / _2982;
          float _3127 = _3124 / _2982;
          _3129 = _3125;
          _3130 = _3126;
          _3131 = _3127;
        } else {
          _3129 = _1956;
          _3130 = _1957;
          _3131 = _1958;
        }
        float _3134 = (COM_176[5].InputLutSettings_008) * _3129;
        float _3135 = (COM_176[5].InputLutSettings_008) * _3130;
        float _3136 = (COM_176[5].InputLutSettings_008) * _3131;
        float _3137 = _3134 + _2943;
        float _3138 = _3135 + _2944;
        float _3139 = _3136 + _2945;
        _3141 = _3137;
        _3142 = _3138;
        _3143 = _3139;
      } else {
        _3141 = _2943;
        _3142 = _2944;
        _3143 = _2945;
      }
      bool _3146 = ((uint)COM_304 > (uint)6);
      if (_3146) {
        bool _3150 = ((COM_176[6].InputLutSettings_000) > 0.0f);
        if (_3150) {
          int _3154 = (COM_176[6].InputLutSettings_012) & 15;
          int _3155 = (uint)((int)(COM_176[6].InputLutSettings_012)) >> 4;
          int _3156 = _3155 & 15;
          bool _3157 = ((uint)_3154 < (uint)2);
          if (_3157) {
            float _3159 = max(_1956, _1957);
            float _3160 = max(_3159, _1958);
            float _3161 = max(_3160, 9.999999974752427e-07f);
            float _3162 = _3161 * 1.9047620296478271f;
            float _3163 = 5.809524059295654f - _3162;
            float _3164 = _3163 * _3161;
            float _3165 = _3164 + -0.42976200580596924f;
            float _3166 = _3165 * 0.25f;
            float _3167 = 1.0f - _3161;
            float _3168 = abs(_3167);
            bool _3169 = (_3168 < 0.5249999761581421f);
            float _3170 = saturate(_3161);
            float _3171 = select(_3169, _3166, _3170);
            float _3172 = _3171 / _3161;
            float _3173 = _3172 * _1956;
            float _3174 = _3172 * _1957;
            float _3175 = _3172 * _1958;
            _3177 = _3173;
            _3178 = _3174;
            _3179 = _3175;
            _3180 = _3172;
          } else {
            _3177 = _1956;
            _3178 = _1957;
            _3179 = _1958;
            _3180 = 1.0f;
          }
          bool _3181 = (_3154 == 0);
          if (!_3181) {
            bool _3183 = (_3154 == 1);
            if (!_3183) {
              bool _3185 = (_3154 == 2);
              if (_3185) {
                bool _3187 = (_3177 > 0.010591000318527222f);
                bool _3188 = (_3178 > 0.010591000318527222f);
                bool _3189 = (_3179 > 0.010591000318527222f);
                float _3190 = _3177 * 5.555555820465088f;
                float _3191 = _3178 * 5.555555820465088f;
                float _3192 = _3179 * 5.555555820465088f;
                float _3193 = _3190 + 0.052271999418735504f;
                float _3194 = _3191 + 0.052271999418735504f;
                float _3195 = _3192 + 0.052271999418735504f;
                float _3196 = log2(_3193);
                float _3197 = log2(_3194);
                float _3198 = log2(_3195);
                float _3199 = _3196 * 0.07441160827875137f;
                float _3200 = _3197 * 0.07441160827875137f;
                float _3201 = _3198 * 0.07441160827875137f;
                float _3202 = _3199 + 0.3855369985103607f;
                float _3203 = _3200 + 0.3855369985103607f;
                float _3204 = _3201 + 0.3855369985103607f;
                float _3205 = _3177 * 5.367654800415039f;
                float _3206 = _3178 * 5.367654800415039f;
                float _3207 = _3179 * 5.367654800415039f;
                float _3208 = _3205 + 0.09280899912118912f;
                float _3209 = _3206 + 0.09280899912118912f;
                float _3210 = _3207 + 0.09280899912118912f;
                float _3211 = select(_3187, _3202, _3208);
                float _3212 = select(_3188, _3203, _3209);
                float _3213 = select(_3189, _3204, _3210);
                _3243 = _3211;
                _3244 = _3212;
                _3245 = _3213;
              } else {
                _3243 = _3177;
                _3244 = _3178;
                _3245 = _3179;
              }
            } else {
              bool _3215 = (_3177 <= 0.0031308000907301903f);
              bool _3216 = (_3178 <= 0.0031308000907301903f);
              bool _3217 = (_3179 <= 0.0031308000907301903f);
              float _3218 = _3177 * 12.920000076293945f;
              float _3219 = _3178 * 12.920000076293945f;
              float _3220 = _3179 * 12.920000076293945f;
              float _3221 = abs(_3177);
              float _3222 = abs(_3178);
              float _3223 = abs(_3179);
              float _3224 = log2(_3221);
              float _3225 = log2(_3222);
              float _3226 = log2(_3223);
              float _3227 = _3224 * 0.4166666567325592f;
              float _3228 = _3225 * 0.4166666567325592f;
              float _3229 = _3226 * 0.4166666567325592f;
              float _3230 = exp2(_3227);
              float _3231 = exp2(_3228);
              float _3232 = exp2(_3229);
              float _3233 = _3230 * 1.0549999475479126f;
              float _3234 = _3231 * 1.0549999475479126f;
              float _3235 = _3232 * 1.0549999475479126f;
              float _3236 = _3233 + -0.054999999701976776f;
              float _3237 = _3234 + -0.054999999701976776f;
              float _3238 = _3235 + -0.054999999701976776f;
              float _3239 = select(_3215, _3218, _3236);
              float _3240 = select(_3216, _3219, _3237);
              float _3241 = select(_3217, _3220, _3238);
              _3243 = _3239;
              _3244 = _3240;
              _3245 = _3241;
            }
          } else {
            _3243 = _3177;
            _3244 = _3178;
            _3245 = _3179;
          }
          float _3246 = (COM_176[6].InputLutSettings_000) * _3243;
          float _3247 = (COM_176[6].InputLutSettings_000) * _3244;
          float _3248 = (COM_176[6].InputLutSettings_000) * _3245;
          float _3250 = _3246 + (COM_176[6].InputLutSettings_004);
          float _3251 = _3247 + (COM_176[6].InputLutSettings_004);
          float _3252 = _3248 + (COM_176[6].InputLutSettings_004);
          float4 _3254 = t0[6u].SampleLevel(s0, float3(_3250, _3251, _3252), 0.0f);
          bool _3258 = (_3156 == 0);
          if (!_3258) {
            bool _3260 = (_3156 == 1);
            if (!_3260) {
              bool _3262 = (_3156 == 2);
              if (_3262) {
                bool _3264 = (_3254.x > 0.1496579945087433f);
                bool _3265 = (_3254.y > 0.1496579945087433f);
                bool _3266 = (_3254.z > 0.1496579945087433f);
                float _3267 = _3254.x + -0.3855369985103607f;
                float _3268 = _3254.y + -0.3855369985103607f;
                float _3269 = _3254.z + -0.3855369985103607f;
                float _3270 = _3267 * 13.438764572143555f;
                float _3271 = _3268 * 13.438764572143555f;
                float _3272 = _3269 * 13.438764572143555f;
                float _3273 = exp2(_3270);
                float _3274 = exp2(_3271);
                float _3275 = exp2(_3272);
                float _3276 = _3273 + -2.0f;
                float _3277 = _3274 + -2.0f;
                float _3278 = _3275 + -2.0f;
                float _3279 = _3276 * 0.17999999225139618f;
                float _3280 = _3277 * 0.17999999225139618f;
                float _3281 = _3278 * 0.17999999225139618f;
                float _3282 = _3254.x + -0.09280899912118912f;
                float _3283 = _3254.y + -0.09280899912118912f;
                float _3284 = _3254.z + -0.09280899912118912f;
                float _3285 = _3282 * 0.1863010972738266f;
                float _3286 = _3283 * 0.1863010972738266f;
                float _3287 = _3284 * 0.1863010972738266f;
                float _3288 = select(_3264, _3279, _3285);
                float _3289 = select(_3265, _3280, _3286);
                float _3290 = select(_3266, _3281, _3287);
                _3320 = _3288;
                _3321 = _3289;
                _3322 = _3290;
              } else {
                _3320 = _3254.x;
                _3321 = _3254.y;
                _3322 = _3254.z;
              }
            } else {
              bool _3292 = (_3254.x <= 0.040449999272823334f);
              bool _3293 = (_3254.y <= 0.040449999272823334f);
              bool _3294 = (_3254.z <= 0.040449999272823334f);
              float _3295 = _3254.x * 0.07739938050508499f;
              float _3296 = _3254.y * 0.07739938050508499f;
              float _3297 = _3254.z * 0.07739938050508499f;
              float _3298 = _3254.x + 0.054999999701976776f;
              float _3299 = _3254.y + 0.054999999701976776f;
              float _3300 = _3254.z + 0.054999999701976776f;
              float _3301 = _3298 * 0.9478673338890076f;
              float _3302 = _3299 * 0.9478673338890076f;
              float _3303 = _3300 * 0.9478673338890076f;
              float _3304 = abs(_3301);
              float _3305 = abs(_3302);
              float _3306 = abs(_3303);
              float _3307 = log2(_3304);
              float _3308 = log2(_3305);
              float _3309 = log2(_3306);
              float _3310 = _3307 * 2.4000000953674316f;
              float _3311 = _3308 * 2.4000000953674316f;
              float _3312 = _3309 * 2.4000000953674316f;
              float _3313 = exp2(_3310);
              float _3314 = exp2(_3311);
              float _3315 = exp2(_3312);
              float _3316 = select(_3292, _3295, _3313);
              float _3317 = select(_3293, _3296, _3314);
              float _3318 = select(_3294, _3297, _3315);
              _3320 = _3316;
              _3321 = _3317;
              _3322 = _3318;
            }
          } else {
            _3320 = _3254.x;
            _3321 = _3254.y;
            _3322 = _3254.z;
          }
          float _3323 = _3320 / _3180;
          float _3324 = _3321 / _3180;
          float _3325 = _3322 / _3180;
          _3327 = _3323;
          _3328 = _3324;
          _3329 = _3325;
        } else {
          _3327 = _1956;
          _3328 = _1957;
          _3329 = _1958;
        }
        float _3332 = (COM_176[6].InputLutSettings_008) * _3327;
        float _3333 = (COM_176[6].InputLutSettings_008) * _3328;
        float _3334 = (COM_176[6].InputLutSettings_008) * _3329;
        float _3335 = _3332 + _3141;
        float _3336 = _3333 + _3142;
        float _3337 = _3334 + _3143;
        _3339 = _3335;
        _3340 = _3336;
        _3341 = _3337;
      } else {
        _3339 = _3141;
        _3340 = _3142;
        _3341 = _3143;
      }
      bool _3344 = ((uint)COM_304 > (uint)7);
      if (_3344) {
        bool _3348 = ((COM_176[7].InputLutSettings_000) > 0.0f);
        if (_3348) {
          int _3352 = (COM_176[7].InputLutSettings_012) & 15;
          int _3353 = (uint)((int)(COM_176[7].InputLutSettings_012)) >> 4;
          int _3354 = _3353 & 15;
          bool _3355 = ((uint)_3352 < (uint)2);
          if (_3355) {
            float _3357 = max(_1956, _1957);
            float _3358 = max(_3357, _1958);
            float _3359 = max(_3358, 9.999999974752427e-07f);
            float _3360 = _3359 * 1.9047620296478271f;
            float _3361 = 5.809524059295654f - _3360;
            float _3362 = _3361 * _3359;
            float _3363 = _3362 + -0.42976200580596924f;
            float _3364 = _3363 * 0.25f;
            float _3365 = 1.0f - _3359;
            float _3366 = abs(_3365);
            bool _3367 = (_3366 < 0.5249999761581421f);
            float _3368 = saturate(_3359);
            float _3369 = select(_3367, _3364, _3368);
            float _3370 = _3369 / _3359;
            float _3371 = _3370 * _1956;
            float _3372 = _3370 * _1957;
            float _3373 = _3370 * _1958;
            _3375 = _3371;
            _3376 = _3372;
            _3377 = _3373;
            _3378 = _3370;
          } else {
            _3375 = _1956;
            _3376 = _1957;
            _3377 = _1958;
            _3378 = 1.0f;
          }
          bool _3379 = (_3352 == 0);
          if (!_3379) {
            bool _3381 = (_3352 == 1);
            if (!_3381) {
              bool _3383 = (_3352 == 2);
              if (_3383) {
                bool _3385 = (_3375 > 0.010591000318527222f);
                bool _3386 = (_3376 > 0.010591000318527222f);
                bool _3387 = (_3377 > 0.010591000318527222f);
                float _3388 = _3375 * 5.555555820465088f;
                float _3389 = _3376 * 5.555555820465088f;
                float _3390 = _3377 * 5.555555820465088f;
                float _3391 = _3388 + 0.052271999418735504f;
                float _3392 = _3389 + 0.052271999418735504f;
                float _3393 = _3390 + 0.052271999418735504f;
                float _3394 = log2(_3391);
                float _3395 = log2(_3392);
                float _3396 = log2(_3393);
                float _3397 = _3394 * 0.07441160827875137f;
                float _3398 = _3395 * 0.07441160827875137f;
                float _3399 = _3396 * 0.07441160827875137f;
                float _3400 = _3397 + 0.3855369985103607f;
                float _3401 = _3398 + 0.3855369985103607f;
                float _3402 = _3399 + 0.3855369985103607f;
                float _3403 = _3375 * 5.367654800415039f;
                float _3404 = _3376 * 5.367654800415039f;
                float _3405 = _3377 * 5.367654800415039f;
                float _3406 = _3403 + 0.09280899912118912f;
                float _3407 = _3404 + 0.09280899912118912f;
                float _3408 = _3405 + 0.09280899912118912f;
                float _3409 = select(_3385, _3400, _3406);
                float _3410 = select(_3386, _3401, _3407);
                float _3411 = select(_3387, _3402, _3408);
                _3441 = _3409;
                _3442 = _3410;
                _3443 = _3411;
              } else {
                _3441 = _3375;
                _3442 = _3376;
                _3443 = _3377;
              }
            } else {
              bool _3413 = (_3375 <= 0.0031308000907301903f);
              bool _3414 = (_3376 <= 0.0031308000907301903f);
              bool _3415 = (_3377 <= 0.0031308000907301903f);
              float _3416 = _3375 * 12.920000076293945f;
              float _3417 = _3376 * 12.920000076293945f;
              float _3418 = _3377 * 12.920000076293945f;
              float _3419 = abs(_3375);
              float _3420 = abs(_3376);
              float _3421 = abs(_3377);
              float _3422 = log2(_3419);
              float _3423 = log2(_3420);
              float _3424 = log2(_3421);
              float _3425 = _3422 * 0.4166666567325592f;
              float _3426 = _3423 * 0.4166666567325592f;
              float _3427 = _3424 * 0.4166666567325592f;
              float _3428 = exp2(_3425);
              float _3429 = exp2(_3426);
              float _3430 = exp2(_3427);
              float _3431 = _3428 * 1.0549999475479126f;
              float _3432 = _3429 * 1.0549999475479126f;
              float _3433 = _3430 * 1.0549999475479126f;
              float _3434 = _3431 + -0.054999999701976776f;
              float _3435 = _3432 + -0.054999999701976776f;
              float _3436 = _3433 + -0.054999999701976776f;
              float _3437 = select(_3413, _3416, _3434);
              float _3438 = select(_3414, _3417, _3435);
              float _3439 = select(_3415, _3418, _3436);
              _3441 = _3437;
              _3442 = _3438;
              _3443 = _3439;
            }
          } else {
            _3441 = _3375;
            _3442 = _3376;
            _3443 = _3377;
          }
          float _3444 = (COM_176[7].InputLutSettings_000) * _3441;
          float _3445 = (COM_176[7].InputLutSettings_000) * _3442;
          float _3446 = (COM_176[7].InputLutSettings_000) * _3443;
          float _3448 = _3444 + (COM_176[7].InputLutSettings_004);
          float _3449 = _3445 + (COM_176[7].InputLutSettings_004);
          float _3450 = _3446 + (COM_176[7].InputLutSettings_004);
          float4 _3452 = t0[7u].SampleLevel(s0, float3(_3448, _3449, _3450), 0.0f);
          bool _3456 = (_3354 == 0);
          if (!_3456) {
            bool _3458 = (_3354 == 1);
            if (!_3458) {
              bool _3460 = (_3354 == 2);
              if (_3460) {
                bool _3462 = (_3452.x > 0.1496579945087433f);
                bool _3463 = (_3452.y > 0.1496579945087433f);
                bool _3464 = (_3452.z > 0.1496579945087433f);
                float _3465 = _3452.x + -0.3855369985103607f;
                float _3466 = _3452.y + -0.3855369985103607f;
                float _3467 = _3452.z + -0.3855369985103607f;
                float _3468 = _3465 * 13.438764572143555f;
                float _3469 = _3466 * 13.438764572143555f;
                float _3470 = _3467 * 13.438764572143555f;
                float _3471 = exp2(_3468);
                float _3472 = exp2(_3469);
                float _3473 = exp2(_3470);
                float _3474 = _3471 + -2.0f;
                float _3475 = _3472 + -2.0f;
                float _3476 = _3473 + -2.0f;
                float _3477 = _3474 * 0.17999999225139618f;
                float _3478 = _3475 * 0.17999999225139618f;
                float _3479 = _3476 * 0.17999999225139618f;
                float _3480 = _3452.x + -0.09280899912118912f;
                float _3481 = _3452.y + -0.09280899912118912f;
                float _3482 = _3452.z + -0.09280899912118912f;
                float _3483 = _3480 * 0.1863010972738266f;
                float _3484 = _3481 * 0.1863010972738266f;
                float _3485 = _3482 * 0.1863010972738266f;
                float _3486 = select(_3462, _3477, _3483);
                float _3487 = select(_3463, _3478, _3484);
                float _3488 = select(_3464, _3479, _3485);
                _3518 = _3486;
                _3519 = _3487;
                _3520 = _3488;
              } else {
                _3518 = _3452.x;
                _3519 = _3452.y;
                _3520 = _3452.z;
              }
            } else {
              bool _3490 = (_3452.x <= 0.040449999272823334f);
              bool _3491 = (_3452.y <= 0.040449999272823334f);
              bool _3492 = (_3452.z <= 0.040449999272823334f);
              float _3493 = _3452.x * 0.07739938050508499f;
              float _3494 = _3452.y * 0.07739938050508499f;
              float _3495 = _3452.z * 0.07739938050508499f;
              float _3496 = _3452.x + 0.054999999701976776f;
              float _3497 = _3452.y + 0.054999999701976776f;
              float _3498 = _3452.z + 0.054999999701976776f;
              float _3499 = _3496 * 0.9478673338890076f;
              float _3500 = _3497 * 0.9478673338890076f;
              float _3501 = _3498 * 0.9478673338890076f;
              float _3502 = abs(_3499);
              float _3503 = abs(_3500);
              float _3504 = abs(_3501);
              float _3505 = log2(_3502);
              float _3506 = log2(_3503);
              float _3507 = log2(_3504);
              float _3508 = _3505 * 2.4000000953674316f;
              float _3509 = _3506 * 2.4000000953674316f;
              float _3510 = _3507 * 2.4000000953674316f;
              float _3511 = exp2(_3508);
              float _3512 = exp2(_3509);
              float _3513 = exp2(_3510);
              float _3514 = select(_3490, _3493, _3511);
              float _3515 = select(_3491, _3494, _3512);
              float _3516 = select(_3492, _3495, _3513);
              _3518 = _3514;
              _3519 = _3515;
              _3520 = _3516;
            }
          } else {
            _3518 = _3452.x;
            _3519 = _3452.y;
            _3520 = _3452.z;
          }
          float _3521 = _3518 / _3378;
          float _3522 = _3519 / _3378;
          float _3523 = _3520 / _3378;
          _3525 = _3521;
          _3526 = _3522;
          _3527 = _3523;
        } else {
          _3525 = _1956;
          _3526 = _1957;
          _3527 = _1958;
        }
        float _3530 = (COM_176[7].InputLutSettings_008) * _3525;
        float _3531 = (COM_176[7].InputLutSettings_008) * _3526;
        float _3532 = (COM_176[7].InputLutSettings_008) * _3527;
        float _3533 = _3530 + _3339;
        float _3534 = _3531 + _3340;
        float _3535 = _3532 + _3341;
        _3537 = _3533;
        _3538 = _3534;
        _3539 = _3535;
      } else {
        _3537 = _3339;
        _3538 = _3340;
        _3539 = _3341;
      }
    } else {
      _3537 = _1956;
      _3538 = _1957;
      _3539 = _1958;
    }
  } else {
    _3537 = _1956;
    _3538 = _1957;
    _3539 = _1958;
  }
  bool _3542 = (COM_324 == 0);
  bool _3544 = (COM_332 == 1);
  bool _3545 = _3542 && _3544;
  if (_3545) {
    float _3547 = _3537 * 0.6274020075798035f;
    float _3548 = mad(0.3292919993400574f, _3538, _3547);
    float _3549 = mad(0.04330600053071976f, _3539, _3548);
    float _3550 = _3537 * 0.06909500062465668f;
    float _3551 = mad(0.919543981552124f, _3538, _3550);
    float _3552 = mad(0.011359999887645245f, _3539, _3551);
    float _3553 = _3537 * 0.016394000500440598f;
    float _3554 = mad(0.08802799880504608f, _3538, _3553);
    float _3555 = mad(0.8955780267715454f, _3539, _3554);
    _3557 = _3549;
    _3558 = _3552;
    _3559 = _3555;
  } else {
    _3557 = _3537;
    _3558 = _3538;
    _3559 = _3539;
  }
  int _3560 = asint(_3557);
  int _3561 = asint(_3558);
  int _3562 = asint(_3559);
  uint _3563 = _3560 + 65536u;
  uint _3564 = _3561 + 65536u;
  uint _3565 = _3562 + 131072u;
  float _3566 = asfloat(_3563);
  float _3567 = asfloat(_3564);
  float _3568 = asfloat(_3565);
  u0[int3((uint)(SV_DispatchThreadID.x), (uint)(SV_DispatchThreadID.y), (uint)(SV_DispatchThreadID.z))] = float4(_3566, _3567, _3568, 0.0f);
}
