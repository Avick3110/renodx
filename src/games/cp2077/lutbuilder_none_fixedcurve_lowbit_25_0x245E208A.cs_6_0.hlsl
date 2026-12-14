// Cyberpunk 2077 2.5: LUT builder none + fixed curve lowbit, vanilla 1:1 baseline (no RenoDX changes).
// 0x245E208A cs_6_0, decompiled from the game bytecode with RenoDX decomp.exe;
// original bytecode and raw decompiler output live outside src/ in tmp/cp2077/original/ (0x245E208A.cs.cso, 0x245E208A.cs_6_0.hlsl).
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
  struct InputLutSettings {
    float InputLutSettings_000;
    float InputLutSettings_004;
    float InputLutSettings_008;
    int InputLutSettings_012;
  } COM_128[8] : packoffset(c008.x);
  int COM_256 : packoffset(c016.x);
  int COM_260 : packoffset(c016.y);
  float COM_264 : packoffset(c016.z);
  float COM_268 : packoffset(c016.w);
  int COM_272 : packoffset(c017.x);
  int COM_276 : packoffset(c017.y);
  float COM_280 : packoffset(c017.z);
  int COM_284 : packoffset(c017.w);
  float COM_288 : packoffset(c018.x);
  float3 COM_292 : packoffset(c018.y);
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
  uint _12 = (int)(COM_260) + -1u;
  float _13 = float((uint)_12);
  float _14 = _7 / _13;
  float _15 = _8 / _13;
  float _16 = _9 / _13;
  float _19 = _14 - COM_268;
  float _20 = _15 - COM_268;
  float _21 = _16 - COM_268;
  float _23 = _19 / COM_264;
  float _24 = _20 / COM_264;
  float _25 = _21 / COM_264;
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
  bool _272 = (COM_276 != 1);
  bool _274 = (COM_256 == 0);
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
  float _1933;
  float _1934;
  float _1935;
  float _1977;
  float _1978;
  float _1979;
  float _1980;
  float _2043;
  float _2044;
  float _2045;
  float _2120;
  float _2121;
  float _2122;
  float _2127;
  float _2128;
  float _2129;
  float _2168;
  float _2169;
  float _2170;
  float _2171;
  float _2234;
  float _2235;
  float _2236;
  float _2311;
  float _2312;
  float _2313;
  float _2318;
  float _2319;
  float _2320;
  float _2330;
  float _2331;
  float _2332;
  float _2366;
  float _2367;
  float _2368;
  float _2369;
  float _2432;
  float _2433;
  float _2434;
  float _2509;
  float _2510;
  float _2511;
  float _2516;
  float _2517;
  float _2518;
  float _2528;
  float _2529;
  float _2530;
  float _2564;
  float _2565;
  float _2566;
  float _2567;
  float _2630;
  float _2631;
  float _2632;
  float _2707;
  float _2708;
  float _2709;
  float _2714;
  float _2715;
  float _2716;
  float _2726;
  float _2727;
  float _2728;
  float _2762;
  float _2763;
  float _2764;
  float _2765;
  float _2828;
  float _2829;
  float _2830;
  float _2905;
  float _2906;
  float _2907;
  float _2912;
  float _2913;
  float _2914;
  float _2924;
  float _2925;
  float _2926;
  float _2960;
  float _2961;
  float _2962;
  float _2963;
  float _3026;
  float _3027;
  float _3028;
  float _3103;
  float _3104;
  float _3105;
  float _3110;
  float _3111;
  float _3112;
  float _3122;
  float _3123;
  float _3124;
  float _3158;
  float _3159;
  float _3160;
  float _3161;
  float _3224;
  float _3225;
  float _3226;
  float _3301;
  float _3302;
  float _3303;
  float _3308;
  float _3309;
  float _3310;
  float _3320;
  float _3321;
  float _3322;
  float _3356;
  float _3357;
  float _3358;
  float _3359;
  float _3422;
  float _3423;
  float _3424;
  float _3499;
  float _3500;
  float _3501;
  float _3506;
  float _3507;
  float _3508;
  float _3518;
  float _3519;
  float _3520;
  float _3538;
  float _3539;
  float _3540;
  if (!_275) {
    bool _279 = ((COM_128[0].InputLutSettings_000) > 0.0f);
    if (_279) {
      int _283 = (COM_128[0].InputLutSettings_012) & 15;
      int _284 = (uint)((int)(COM_128[0].InputLutSettings_012)) >> 4;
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
      float _375 = (COM_128[0].InputLutSettings_000) * _372;
      float _376 = (COM_128[0].InputLutSettings_000) * _373;
      float _377 = (COM_128[0].InputLutSettings_000) * _374;
      float _379 = _375 + (COM_128[0].InputLutSettings_004);
      float _380 = _376 + (COM_128[0].InputLutSettings_004);
      float _381 = _377 + (COM_128[0].InputLutSettings_004);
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
    float _461 = (COM_128[0].InputLutSettings_008) * _456;
    float _462 = (COM_128[0].InputLutSettings_008) * _457;
    float _463 = (COM_128[0].InputLutSettings_008) * _458;
    bool _466 = ((uint)COM_256 > (uint)1);
    if (_466) {
      bool _470 = ((COM_128[1].InputLutSettings_000) > 0.0f);
      if (_470) {
        int _474 = (COM_128[1].InputLutSettings_012) & 15;
        int _475 = (uint)((int)(COM_128[1].InputLutSettings_012)) >> 4;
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
        float _566 = (COM_128[1].InputLutSettings_000) * _563;
        float _567 = (COM_128[1].InputLutSettings_000) * _564;
        float _568 = (COM_128[1].InputLutSettings_000) * _565;
        float _570 = _566 + (COM_128[1].InputLutSettings_004);
        float _571 = _567 + (COM_128[1].InputLutSettings_004);
        float _572 = _568 + (COM_128[1].InputLutSettings_004);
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
      float _652 = (COM_128[1].InputLutSettings_008) * _647;
      float _653 = (COM_128[1].InputLutSettings_008) * _648;
      float _654 = (COM_128[1].InputLutSettings_008) * _649;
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
    bool _664 = ((uint)COM_256 > (uint)2);
    if (_664) {
      bool _668 = ((COM_128[2].InputLutSettings_000) > 0.0f);
      if (_668) {
        int _672 = (COM_128[2].InputLutSettings_012) & 15;
        int _673 = (uint)((int)(COM_128[2].InputLutSettings_012)) >> 4;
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
        float _764 = (COM_128[2].InputLutSettings_000) * _761;
        float _765 = (COM_128[2].InputLutSettings_000) * _762;
        float _766 = (COM_128[2].InputLutSettings_000) * _763;
        float _768 = _764 + (COM_128[2].InputLutSettings_004);
        float _769 = _765 + (COM_128[2].InputLutSettings_004);
        float _770 = _766 + (COM_128[2].InputLutSettings_004);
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
      float _850 = (COM_128[2].InputLutSettings_008) * _845;
      float _851 = (COM_128[2].InputLutSettings_008) * _846;
      float _852 = (COM_128[2].InputLutSettings_008) * _847;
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
    bool _862 = ((uint)COM_256 > (uint)3);
    if (_862) {
      bool _866 = ((COM_128[3].InputLutSettings_000) > 0.0f);
      if (_866) {
        int _870 = (COM_128[3].InputLutSettings_012) & 15;
        int _871 = (uint)((int)(COM_128[3].InputLutSettings_012)) >> 4;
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
        float _962 = (COM_128[3].InputLutSettings_000) * _959;
        float _963 = (COM_128[3].InputLutSettings_000) * _960;
        float _964 = (COM_128[3].InputLutSettings_000) * _961;
        float _966 = _962 + (COM_128[3].InputLutSettings_004);
        float _967 = _963 + (COM_128[3].InputLutSettings_004);
        float _968 = _964 + (COM_128[3].InputLutSettings_004);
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
      float _1048 = (COM_128[3].InputLutSettings_008) * _1043;
      float _1049 = (COM_128[3].InputLutSettings_008) * _1044;
      float _1050 = (COM_128[3].InputLutSettings_008) * _1045;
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
    bool _1060 = ((uint)COM_256 > (uint)4);
    if (_1060) {
      bool _1064 = ((COM_128[4].InputLutSettings_000) > 0.0f);
      if (_1064) {
        int _1068 = (COM_128[4].InputLutSettings_012) & 15;
        int _1069 = (uint)((int)(COM_128[4].InputLutSettings_012)) >> 4;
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
        float _1160 = (COM_128[4].InputLutSettings_000) * _1157;
        float _1161 = (COM_128[4].InputLutSettings_000) * _1158;
        float _1162 = (COM_128[4].InputLutSettings_000) * _1159;
        float _1164 = _1160 + (COM_128[4].InputLutSettings_004);
        float _1165 = _1161 + (COM_128[4].InputLutSettings_004);
        float _1166 = _1162 + (COM_128[4].InputLutSettings_004);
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
      float _1246 = (COM_128[4].InputLutSettings_008) * _1241;
      float _1247 = (COM_128[4].InputLutSettings_008) * _1242;
      float _1248 = (COM_128[4].InputLutSettings_008) * _1243;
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
    bool _1258 = ((uint)COM_256 > (uint)5);
    if (_1258) {
      bool _1262 = ((COM_128[5].InputLutSettings_000) > 0.0f);
      if (_1262) {
        int _1266 = (COM_128[5].InputLutSettings_012) & 15;
        int _1267 = (uint)((int)(COM_128[5].InputLutSettings_012)) >> 4;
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
        float _1358 = (COM_128[5].InputLutSettings_000) * _1355;
        float _1359 = (COM_128[5].InputLutSettings_000) * _1356;
        float _1360 = (COM_128[5].InputLutSettings_000) * _1357;
        float _1362 = _1358 + (COM_128[5].InputLutSettings_004);
        float _1363 = _1359 + (COM_128[5].InputLutSettings_004);
        float _1364 = _1360 + (COM_128[5].InputLutSettings_004);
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
      float _1444 = (COM_128[5].InputLutSettings_008) * _1439;
      float _1445 = (COM_128[5].InputLutSettings_008) * _1440;
      float _1446 = (COM_128[5].InputLutSettings_008) * _1441;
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
    bool _1456 = ((uint)COM_256 > (uint)6);
    if (_1456) {
      bool _1460 = ((COM_128[6].InputLutSettings_000) > 0.0f);
      if (_1460) {
        int _1464 = (COM_128[6].InputLutSettings_012) & 15;
        int _1465 = (uint)((int)(COM_128[6].InputLutSettings_012)) >> 4;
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
        float _1556 = (COM_128[6].InputLutSettings_000) * _1553;
        float _1557 = (COM_128[6].InputLutSettings_000) * _1554;
        float _1558 = (COM_128[6].InputLutSettings_000) * _1555;
        float _1560 = _1556 + (COM_128[6].InputLutSettings_004);
        float _1561 = _1557 + (COM_128[6].InputLutSettings_004);
        float _1562 = _1558 + (COM_128[6].InputLutSettings_004);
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
      float _1642 = (COM_128[6].InputLutSettings_008) * _1637;
      float _1643 = (COM_128[6].InputLutSettings_008) * _1638;
      float _1644 = (COM_128[6].InputLutSettings_008) * _1639;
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
    bool _1654 = ((uint)COM_256 > (uint)7);
    if (_1654) {
      bool _1658 = ((COM_128[7].InputLutSettings_000) > 0.0f);
      if (_1658) {
        int _1662 = (COM_128[7].InputLutSettings_012) & 15;
        int _1663 = (uint)((int)(COM_128[7].InputLutSettings_012)) >> 4;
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
        float _1754 = (COM_128[7].InputLutSettings_000) * _1751;
        float _1755 = (COM_128[7].InputLutSettings_000) * _1752;
        float _1756 = (COM_128[7].InputLutSettings_000) * _1753;
        float _1758 = _1754 + (COM_128[7].InputLutSettings_004);
        float _1759 = _1755 + (COM_128[7].InputLutSettings_004);
        float _1760 = _1756 + (COM_128[7].InputLutSettings_004);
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
      float _1840 = (COM_128[7].InputLutSettings_008) * _1835;
      float _1841 = (COM_128[7].InputLutSettings_008) * _1836;
      float _1842 = (COM_128[7].InputLutSettings_008) * _1837;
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
  float _1852 = COM_280 * _1847;
  float _1853 = COM_280 * _1848;
  float _1854 = COM_280 * _1849;
  bool _1857 = (COM_272 == 0);
  if (!_1857) {
    float _1859 = _1852 * 0.6000000238418579f;
    float _1860 = _1853 * 0.6000000238418579f;
    float _1861 = _1854 * 0.6000000238418579f;
    float _1862 = _1852 * 9.480000495910645f;
    float _1863 = _1853 * 9.480000495910645f;
    float _1864 = _1854 * 9.480000495910645f;
    float _1865 = _1862 + 2.119999885559082f;
    float _1866 = _1863 + 2.119999885559082f;
    float _1867 = _1864 + 2.119999885559082f;
    float _1868 = _1865 * _1859;
    float _1869 = _1866 * _1860;
    float _1870 = _1867 * _1861;
    float _1871 = _1852 * 0.7200000286102295f;
    float _1872 = _1853 * 0.7200000286102295f;
    float _1873 = _1854 * 0.7200000286102295f;
    float _1874 = _1871 + 5.920000076293945f;
    float _1875 = _1872 + 5.920000076293945f;
    float _1876 = _1873 + 5.920000076293945f;
    float _1877 = _1874 * _1859;
    float _1878 = _1875 * _1860;
    float _1879 = _1876 * _1861;
    float _1880 = _1877 + 1.899999976158142f;
    float _1881 = _1878 + 1.899999976158142f;
    float _1882 = _1879 + 1.899999976158142f;
    float _1883 = _1868 / _1880;
    float _1884 = _1869 / _1881;
    float _1885 = _1870 / _1882;
    _1933 = _1883;
    _1934 = _1884;
    _1935 = _1885;
  } else {
    float _1887 = _1852 * 0.5971900224685669f;
    float _1888 = mad(0.35457998514175415f, _1853, _1887);
    float _1889 = mad(0.04822999984025955f, _1854, _1888);
    float _1890 = _1852 * 0.07599999755620956f;
    float _1891 = mad(0.9083399772644043f, _1853, _1890);
    float _1892 = mad(0.01565999910235405f, _1854, _1891);
    float _1893 = _1852 * 0.0284000001847744f;
    float _1894 = mad(0.1338299959897995f, _1853, _1893);
    float _1895 = mad(0.8377699851989746f, _1854, _1894);
    float _1896 = _1889 + 0.024578599259257317f;
    float _1897 = _1892 + 0.024578599259257317f;
    float _1898 = _1895 + 0.024578599259257317f;
    float _1899 = _1896 * _1889;
    float _1900 = _1897 * _1892;
    float _1901 = _1898 * _1895;
    float _1902 = _1899 + -9.053700341610238e-05f;
    float _1903 = _1900 + -9.053700341610238e-05f;
    float _1904 = _1901 + -9.053700341610238e-05f;
    float _1905 = _1889 * 0.9837290048599243f;
    float _1906 = _1892 * 0.9837290048599243f;
    float _1907 = _1895 * 0.9837290048599243f;
    float _1908 = _1905 + 0.4329510033130646f;
    float _1909 = _1906 + 0.4329510033130646f;
    float _1910 = _1907 + 0.4329510033130646f;
    float _1911 = _1908 * _1889;
    float _1912 = _1909 * _1892;
    float _1913 = _1910 * _1895;
    float _1914 = _1911 + 0.23808099329471588f;
    float _1915 = _1912 + 0.23808099329471588f;
    float _1916 = _1913 + 0.23808099329471588f;
    float _1917 = _1902 / _1914;
    float _1918 = _1903 / _1915;
    float _1919 = _1904 / _1916;
    float _1920 = _1917 * 1.6047500371932983f;
    float _1921 = mad(-0.5310800075531006f, _1918, _1920);
    float _1922 = mad(-0.07366999983787537f, _1919, _1921);
    float _1923 = _1917 * -0.10208000242710114f;
    float _1924 = mad(1.1081299781799316f, _1918, _1923);
    float _1925 = mad(-0.006049999967217445f, _1919, _1924);
    float _1926 = _1917 * -0.003269999986514449f;
    float _1927 = mad(-0.07276000082492828f, _1918, _1926);
    float _1928 = mad(1.0760200023651123f, _1919, _1927);
    float _1929 = saturate(_1922);
    float _1930 = saturate(_1925);
    float _1931 = saturate(_1928);
    _1933 = _1929;
    _1934 = _1930;
    _1935 = _1931;
  }
  float _1938 = COM_288 * _1933;
  float _1939 = COM_288 * _1934;
  float _1940 = COM_288 * _1935;
  bool _1942 = (COM_276 == 0);
  if (_1942) {
    bool _1946 = (COM_256 == 0);
    if (!_1946) {
      bool _1950 = ((COM_128[0].InputLutSettings_000) > 0.0f);
      if (_1950) {
        int _1954 = (COM_128[0].InputLutSettings_012) & 15;
        int _1955 = (uint)((int)(COM_128[0].InputLutSettings_012)) >> 4;
        int _1956 = _1955 & 15;
        bool _1957 = ((uint)_1954 < (uint)2);
        if (_1957) {
          float _1959 = max(_1938, _1939);
          float _1960 = max(_1959, _1940);
          float _1961 = max(_1960, 9.999999974752427e-07f);
          float _1962 = _1961 * 1.9047620296478271f;
          float _1963 = 5.809524059295654f - _1962;
          float _1964 = _1963 * _1961;
          float _1965 = _1964 + -0.42976200580596924f;
          float _1966 = _1965 * 0.25f;
          float _1967 = 1.0f - _1961;
          float _1968 = abs(_1967);
          bool _1969 = (_1968 < 0.5249999761581421f);
          float _1970 = saturate(_1961);
          float _1971 = select(_1969, _1966, _1970);
          float _1972 = _1971 / _1961;
          float _1973 = _1972 * _1938;
          float _1974 = _1972 * _1939;
          float _1975 = _1972 * _1940;
          _1977 = _1972;
          _1978 = _1973;
          _1979 = _1974;
          _1980 = _1975;
        } else {
          _1977 = 1.0f;
          _1978 = _1938;
          _1979 = _1939;
          _1980 = _1940;
        }
        bool _1981 = (_1954 == 0);
        if (!_1981) {
          bool _1983 = (_1954 == 1);
          if (!_1983) {
            bool _1985 = (_1954 == 2);
            if (_1985) {
              bool _1987 = (_1978 > 0.010591000318527222f);
              bool _1988 = (_1979 > 0.010591000318527222f);
              bool _1989 = (_1980 > 0.010591000318527222f);
              float _1990 = _1978 * 5.555555820465088f;
              float _1991 = _1979 * 5.555555820465088f;
              float _1992 = _1980 * 5.555555820465088f;
              float _1993 = _1990 + 0.052271999418735504f;
              float _1994 = _1991 + 0.052271999418735504f;
              float _1995 = _1992 + 0.052271999418735504f;
              float _1996 = log2(_1993);
              float _1997 = log2(_1994);
              float _1998 = log2(_1995);
              float _1999 = _1996 * 0.07441160827875137f;
              float _2000 = _1997 * 0.07441160827875137f;
              float _2001 = _1998 * 0.07441160827875137f;
              float _2002 = _1999 + 0.3855369985103607f;
              float _2003 = _2000 + 0.3855369985103607f;
              float _2004 = _2001 + 0.3855369985103607f;
              float _2005 = _1978 * 5.367654800415039f;
              float _2006 = _1979 * 5.367654800415039f;
              float _2007 = _1980 * 5.367654800415039f;
              float _2008 = _2005 + 0.09280899912118912f;
              float _2009 = _2006 + 0.09280899912118912f;
              float _2010 = _2007 + 0.09280899912118912f;
              float _2011 = select(_1987, _2002, _2008);
              float _2012 = select(_1988, _2003, _2009);
              float _2013 = select(_1989, _2004, _2010);
              _2043 = _2011;
              _2044 = _2012;
              _2045 = _2013;
            } else {
              _2043 = _1978;
              _2044 = _1979;
              _2045 = _1980;
            }
          } else {
            bool _2015 = (_1978 <= 0.0031308000907301903f);
            bool _2016 = (_1979 <= 0.0031308000907301903f);
            bool _2017 = (_1980 <= 0.0031308000907301903f);
            float _2018 = _1978 * 12.920000076293945f;
            float _2019 = _1979 * 12.920000076293945f;
            float _2020 = _1980 * 12.920000076293945f;
            float _2021 = abs(_1978);
            float _2022 = abs(_1979);
            float _2023 = abs(_1980);
            float _2024 = log2(_2021);
            float _2025 = log2(_2022);
            float _2026 = log2(_2023);
            float _2027 = _2024 * 0.4166666567325592f;
            float _2028 = _2025 * 0.4166666567325592f;
            float _2029 = _2026 * 0.4166666567325592f;
            float _2030 = exp2(_2027);
            float _2031 = exp2(_2028);
            float _2032 = exp2(_2029);
            float _2033 = _2030 * 1.0549999475479126f;
            float _2034 = _2031 * 1.0549999475479126f;
            float _2035 = _2032 * 1.0549999475479126f;
            float _2036 = _2033 + -0.054999999701976776f;
            float _2037 = _2034 + -0.054999999701976776f;
            float _2038 = _2035 + -0.054999999701976776f;
            float _2039 = select(_2015, _2018, _2036);
            float _2040 = select(_2016, _2019, _2037);
            float _2041 = select(_2017, _2020, _2038);
            _2043 = _2039;
            _2044 = _2040;
            _2045 = _2041;
          }
        } else {
          _2043 = _1978;
          _2044 = _1979;
          _2045 = _1980;
        }
        float _2046 = (COM_128[0].InputLutSettings_000) * _2043;
        float _2047 = (COM_128[0].InputLutSettings_000) * _2044;
        float _2048 = (COM_128[0].InputLutSettings_000) * _2045;
        float _2050 = _2046 + (COM_128[0].InputLutSettings_004);
        float _2051 = _2047 + (COM_128[0].InputLutSettings_004);
        float _2052 = _2048 + (COM_128[0].InputLutSettings_004);
        float4 _2054 = t0[0u].SampleLevel(s0, float3(_2050, _2051, _2052), 0.0f);
        bool _2058 = (_1956 == 0);
        if (!_2058) {
          bool _2060 = (_1956 == 1);
          if (!_2060) {
            bool _2062 = (_1956 == 2);
            if (_2062) {
              bool _2064 = (_2054.x > 0.1496579945087433f);
              bool _2065 = (_2054.y > 0.1496579945087433f);
              bool _2066 = (_2054.z > 0.1496579945087433f);
              float _2067 = _2054.x + -0.3855369985103607f;
              float _2068 = _2054.y + -0.3855369985103607f;
              float _2069 = _2054.z + -0.3855369985103607f;
              float _2070 = _2067 * 13.438764572143555f;
              float _2071 = _2068 * 13.438764572143555f;
              float _2072 = _2069 * 13.438764572143555f;
              float _2073 = exp2(_2070);
              float _2074 = exp2(_2071);
              float _2075 = exp2(_2072);
              float _2076 = _2073 + -2.0f;
              float _2077 = _2074 + -2.0f;
              float _2078 = _2075 + -2.0f;
              float _2079 = _2076 * 0.17999999225139618f;
              float _2080 = _2077 * 0.17999999225139618f;
              float _2081 = _2078 * 0.17999999225139618f;
              float _2082 = _2054.x + -0.09280899912118912f;
              float _2083 = _2054.y + -0.09280899912118912f;
              float _2084 = _2054.z + -0.09280899912118912f;
              float _2085 = _2082 * 0.1863010972738266f;
              float _2086 = _2083 * 0.1863010972738266f;
              float _2087 = _2084 * 0.1863010972738266f;
              float _2088 = select(_2064, _2079, _2085);
              float _2089 = select(_2065, _2080, _2086);
              float _2090 = select(_2066, _2081, _2087);
              _2120 = _2088;
              _2121 = _2089;
              _2122 = _2090;
            } else {
              _2120 = _2054.x;
              _2121 = _2054.y;
              _2122 = _2054.z;
            }
          } else {
            bool _2092 = (_2054.x <= 0.040449999272823334f);
            bool _2093 = (_2054.y <= 0.040449999272823334f);
            bool _2094 = (_2054.z <= 0.040449999272823334f);
            float _2095 = _2054.x * 0.07739938050508499f;
            float _2096 = _2054.y * 0.07739938050508499f;
            float _2097 = _2054.z * 0.07739938050508499f;
            float _2098 = _2054.x + 0.054999999701976776f;
            float _2099 = _2054.y + 0.054999999701976776f;
            float _2100 = _2054.z + 0.054999999701976776f;
            float _2101 = _2098 * 0.9478673338890076f;
            float _2102 = _2099 * 0.9478673338890076f;
            float _2103 = _2100 * 0.9478673338890076f;
            float _2104 = abs(_2101);
            float _2105 = abs(_2102);
            float _2106 = abs(_2103);
            float _2107 = log2(_2104);
            float _2108 = log2(_2105);
            float _2109 = log2(_2106);
            float _2110 = _2107 * 2.4000000953674316f;
            float _2111 = _2108 * 2.4000000953674316f;
            float _2112 = _2109 * 2.4000000953674316f;
            float _2113 = exp2(_2110);
            float _2114 = exp2(_2111);
            float _2115 = exp2(_2112);
            float _2116 = select(_2092, _2095, _2113);
            float _2117 = select(_2093, _2096, _2114);
            float _2118 = select(_2094, _2097, _2115);
            _2120 = _2116;
            _2121 = _2117;
            _2122 = _2118;
          }
        } else {
          _2120 = _2054.x;
          _2121 = _2054.y;
          _2122 = _2054.z;
        }
        float _2123 = _2120 / _1977;
        float _2124 = _2121 / _1977;
        float _2125 = _2122 / _1977;
        _2127 = _2123;
        _2128 = _2124;
        _2129 = _2125;
      } else {
        _2127 = _1938;
        _2128 = _1939;
        _2129 = _1940;
      }
      float _2132 = (COM_128[0].InputLutSettings_008) * _2127;
      float _2133 = (COM_128[0].InputLutSettings_008) * _2128;
      float _2134 = (COM_128[0].InputLutSettings_008) * _2129;
      bool _2137 = ((uint)COM_256 > (uint)1);
      if (_2137) {
        bool _2141 = ((COM_128[1].InputLutSettings_000) > 0.0f);
        if (_2141) {
          int _2145 = (COM_128[1].InputLutSettings_012) & 15;
          int _2146 = (uint)((int)(COM_128[1].InputLutSettings_012)) >> 4;
          int _2147 = _2146 & 15;
          bool _2148 = ((uint)_2145 < (uint)2);
          if (_2148) {
            float _2150 = max(_1938, _1939);
            float _2151 = max(_2150, _1940);
            float _2152 = max(_2151, 9.999999974752427e-07f);
            float _2153 = _2152 * 1.9047620296478271f;
            float _2154 = 5.809524059295654f - _2153;
            float _2155 = _2154 * _2152;
            float _2156 = _2155 + -0.42976200580596924f;
            float _2157 = _2156 * 0.25f;
            float _2158 = 1.0f - _2152;
            float _2159 = abs(_2158);
            bool _2160 = (_2159 < 0.5249999761581421f);
            float _2161 = saturate(_2152);
            float _2162 = select(_2160, _2157, _2161);
            float _2163 = _2162 / _2152;
            float _2164 = _2163 * _1938;
            float _2165 = _2163 * _1939;
            float _2166 = _2163 * _1940;
            _2168 = _2163;
            _2169 = _2164;
            _2170 = _2165;
            _2171 = _2166;
          } else {
            _2168 = 1.0f;
            _2169 = _1938;
            _2170 = _1939;
            _2171 = _1940;
          }
          bool _2172 = (_2145 == 0);
          if (!_2172) {
            bool _2174 = (_2145 == 1);
            if (!_2174) {
              bool _2176 = (_2145 == 2);
              if (_2176) {
                bool _2178 = (_2169 > 0.010591000318527222f);
                bool _2179 = (_2170 > 0.010591000318527222f);
                bool _2180 = (_2171 > 0.010591000318527222f);
                float _2181 = _2169 * 5.555555820465088f;
                float _2182 = _2170 * 5.555555820465088f;
                float _2183 = _2171 * 5.555555820465088f;
                float _2184 = _2181 + 0.052271999418735504f;
                float _2185 = _2182 + 0.052271999418735504f;
                float _2186 = _2183 + 0.052271999418735504f;
                float _2187 = log2(_2184);
                float _2188 = log2(_2185);
                float _2189 = log2(_2186);
                float _2190 = _2187 * 0.07441160827875137f;
                float _2191 = _2188 * 0.07441160827875137f;
                float _2192 = _2189 * 0.07441160827875137f;
                float _2193 = _2190 + 0.3855369985103607f;
                float _2194 = _2191 + 0.3855369985103607f;
                float _2195 = _2192 + 0.3855369985103607f;
                float _2196 = _2169 * 5.367654800415039f;
                float _2197 = _2170 * 5.367654800415039f;
                float _2198 = _2171 * 5.367654800415039f;
                float _2199 = _2196 + 0.09280899912118912f;
                float _2200 = _2197 + 0.09280899912118912f;
                float _2201 = _2198 + 0.09280899912118912f;
                float _2202 = select(_2178, _2193, _2199);
                float _2203 = select(_2179, _2194, _2200);
                float _2204 = select(_2180, _2195, _2201);
                _2234 = _2202;
                _2235 = _2203;
                _2236 = _2204;
              } else {
                _2234 = _2169;
                _2235 = _2170;
                _2236 = _2171;
              }
            } else {
              bool _2206 = (_2169 <= 0.0031308000907301903f);
              bool _2207 = (_2170 <= 0.0031308000907301903f);
              bool _2208 = (_2171 <= 0.0031308000907301903f);
              float _2209 = _2169 * 12.920000076293945f;
              float _2210 = _2170 * 12.920000076293945f;
              float _2211 = _2171 * 12.920000076293945f;
              float _2212 = abs(_2169);
              float _2213 = abs(_2170);
              float _2214 = abs(_2171);
              float _2215 = log2(_2212);
              float _2216 = log2(_2213);
              float _2217 = log2(_2214);
              float _2218 = _2215 * 0.4166666567325592f;
              float _2219 = _2216 * 0.4166666567325592f;
              float _2220 = _2217 * 0.4166666567325592f;
              float _2221 = exp2(_2218);
              float _2222 = exp2(_2219);
              float _2223 = exp2(_2220);
              float _2224 = _2221 * 1.0549999475479126f;
              float _2225 = _2222 * 1.0549999475479126f;
              float _2226 = _2223 * 1.0549999475479126f;
              float _2227 = _2224 + -0.054999999701976776f;
              float _2228 = _2225 + -0.054999999701976776f;
              float _2229 = _2226 + -0.054999999701976776f;
              float _2230 = select(_2206, _2209, _2227);
              float _2231 = select(_2207, _2210, _2228);
              float _2232 = select(_2208, _2211, _2229);
              _2234 = _2230;
              _2235 = _2231;
              _2236 = _2232;
            }
          } else {
            _2234 = _2169;
            _2235 = _2170;
            _2236 = _2171;
          }
          float _2237 = (COM_128[1].InputLutSettings_000) * _2234;
          float _2238 = (COM_128[1].InputLutSettings_000) * _2235;
          float _2239 = (COM_128[1].InputLutSettings_000) * _2236;
          float _2241 = _2237 + (COM_128[1].InputLutSettings_004);
          float _2242 = _2238 + (COM_128[1].InputLutSettings_004);
          float _2243 = _2239 + (COM_128[1].InputLutSettings_004);
          float4 _2245 = t0[1u].SampleLevel(s0, float3(_2241, _2242, _2243), 0.0f);
          bool _2249 = (_2147 == 0);
          if (!_2249) {
            bool _2251 = (_2147 == 1);
            if (!_2251) {
              bool _2253 = (_2147 == 2);
              if (_2253) {
                bool _2255 = (_2245.x > 0.1496579945087433f);
                bool _2256 = (_2245.y > 0.1496579945087433f);
                bool _2257 = (_2245.z > 0.1496579945087433f);
                float _2258 = _2245.x + -0.3855369985103607f;
                float _2259 = _2245.y + -0.3855369985103607f;
                float _2260 = _2245.z + -0.3855369985103607f;
                float _2261 = _2258 * 13.438764572143555f;
                float _2262 = _2259 * 13.438764572143555f;
                float _2263 = _2260 * 13.438764572143555f;
                float _2264 = exp2(_2261);
                float _2265 = exp2(_2262);
                float _2266 = exp2(_2263);
                float _2267 = _2264 + -2.0f;
                float _2268 = _2265 + -2.0f;
                float _2269 = _2266 + -2.0f;
                float _2270 = _2267 * 0.17999999225139618f;
                float _2271 = _2268 * 0.17999999225139618f;
                float _2272 = _2269 * 0.17999999225139618f;
                float _2273 = _2245.x + -0.09280899912118912f;
                float _2274 = _2245.y + -0.09280899912118912f;
                float _2275 = _2245.z + -0.09280899912118912f;
                float _2276 = _2273 * 0.1863010972738266f;
                float _2277 = _2274 * 0.1863010972738266f;
                float _2278 = _2275 * 0.1863010972738266f;
                float _2279 = select(_2255, _2270, _2276);
                float _2280 = select(_2256, _2271, _2277);
                float _2281 = select(_2257, _2272, _2278);
                _2311 = _2279;
                _2312 = _2280;
                _2313 = _2281;
              } else {
                _2311 = _2245.x;
                _2312 = _2245.y;
                _2313 = _2245.z;
              }
            } else {
              bool _2283 = (_2245.x <= 0.040449999272823334f);
              bool _2284 = (_2245.y <= 0.040449999272823334f);
              bool _2285 = (_2245.z <= 0.040449999272823334f);
              float _2286 = _2245.x * 0.07739938050508499f;
              float _2287 = _2245.y * 0.07739938050508499f;
              float _2288 = _2245.z * 0.07739938050508499f;
              float _2289 = _2245.x + 0.054999999701976776f;
              float _2290 = _2245.y + 0.054999999701976776f;
              float _2291 = _2245.z + 0.054999999701976776f;
              float _2292 = _2289 * 0.9478673338890076f;
              float _2293 = _2290 * 0.9478673338890076f;
              float _2294 = _2291 * 0.9478673338890076f;
              float _2295 = abs(_2292);
              float _2296 = abs(_2293);
              float _2297 = abs(_2294);
              float _2298 = log2(_2295);
              float _2299 = log2(_2296);
              float _2300 = log2(_2297);
              float _2301 = _2298 * 2.4000000953674316f;
              float _2302 = _2299 * 2.4000000953674316f;
              float _2303 = _2300 * 2.4000000953674316f;
              float _2304 = exp2(_2301);
              float _2305 = exp2(_2302);
              float _2306 = exp2(_2303);
              float _2307 = select(_2283, _2286, _2304);
              float _2308 = select(_2284, _2287, _2305);
              float _2309 = select(_2285, _2288, _2306);
              _2311 = _2307;
              _2312 = _2308;
              _2313 = _2309;
            }
          } else {
            _2311 = _2245.x;
            _2312 = _2245.y;
            _2313 = _2245.z;
          }
          float _2314 = _2311 / _2168;
          float _2315 = _2312 / _2168;
          float _2316 = _2313 / _2168;
          _2318 = _2314;
          _2319 = _2315;
          _2320 = _2316;
        } else {
          _2318 = _1938;
          _2319 = _1939;
          _2320 = _1940;
        }
        float _2323 = (COM_128[1].InputLutSettings_008) * _2318;
        float _2324 = (COM_128[1].InputLutSettings_008) * _2319;
        float _2325 = (COM_128[1].InputLutSettings_008) * _2320;
        float _2326 = _2323 + _2132;
        float _2327 = _2324 + _2133;
        float _2328 = _2325 + _2134;
        _2330 = _2326;
        _2331 = _2327;
        _2332 = _2328;
      } else {
        _2330 = _2132;
        _2331 = _2133;
        _2332 = _2134;
      }
      bool _2335 = ((uint)COM_256 > (uint)2);
      if (_2335) {
        bool _2339 = ((COM_128[2].InputLutSettings_000) > 0.0f);
        if (_2339) {
          int _2343 = (COM_128[2].InputLutSettings_012) & 15;
          int _2344 = (uint)((int)(COM_128[2].InputLutSettings_012)) >> 4;
          int _2345 = _2344 & 15;
          bool _2346 = ((uint)_2343 < (uint)2);
          if (_2346) {
            float _2348 = max(_1938, _1939);
            float _2349 = max(_2348, _1940);
            float _2350 = max(_2349, 9.999999974752427e-07f);
            float _2351 = _2350 * 1.9047620296478271f;
            float _2352 = 5.809524059295654f - _2351;
            float _2353 = _2352 * _2350;
            float _2354 = _2353 + -0.42976200580596924f;
            float _2355 = _2354 * 0.25f;
            float _2356 = 1.0f - _2350;
            float _2357 = abs(_2356);
            bool _2358 = (_2357 < 0.5249999761581421f);
            float _2359 = saturate(_2350);
            float _2360 = select(_2358, _2355, _2359);
            float _2361 = _2360 / _2350;
            float _2362 = _2361 * _1938;
            float _2363 = _2361 * _1939;
            float _2364 = _2361 * _1940;
            _2366 = _2361;
            _2367 = _2362;
            _2368 = _2363;
            _2369 = _2364;
          } else {
            _2366 = 1.0f;
            _2367 = _1938;
            _2368 = _1939;
            _2369 = _1940;
          }
          bool _2370 = (_2343 == 0);
          if (!_2370) {
            bool _2372 = (_2343 == 1);
            if (!_2372) {
              bool _2374 = (_2343 == 2);
              if (_2374) {
                bool _2376 = (_2367 > 0.010591000318527222f);
                bool _2377 = (_2368 > 0.010591000318527222f);
                bool _2378 = (_2369 > 0.010591000318527222f);
                float _2379 = _2367 * 5.555555820465088f;
                float _2380 = _2368 * 5.555555820465088f;
                float _2381 = _2369 * 5.555555820465088f;
                float _2382 = _2379 + 0.052271999418735504f;
                float _2383 = _2380 + 0.052271999418735504f;
                float _2384 = _2381 + 0.052271999418735504f;
                float _2385 = log2(_2382);
                float _2386 = log2(_2383);
                float _2387 = log2(_2384);
                float _2388 = _2385 * 0.07441160827875137f;
                float _2389 = _2386 * 0.07441160827875137f;
                float _2390 = _2387 * 0.07441160827875137f;
                float _2391 = _2388 + 0.3855369985103607f;
                float _2392 = _2389 + 0.3855369985103607f;
                float _2393 = _2390 + 0.3855369985103607f;
                float _2394 = _2367 * 5.367654800415039f;
                float _2395 = _2368 * 5.367654800415039f;
                float _2396 = _2369 * 5.367654800415039f;
                float _2397 = _2394 + 0.09280899912118912f;
                float _2398 = _2395 + 0.09280899912118912f;
                float _2399 = _2396 + 0.09280899912118912f;
                float _2400 = select(_2376, _2391, _2397);
                float _2401 = select(_2377, _2392, _2398);
                float _2402 = select(_2378, _2393, _2399);
                _2432 = _2400;
                _2433 = _2401;
                _2434 = _2402;
              } else {
                _2432 = _2367;
                _2433 = _2368;
                _2434 = _2369;
              }
            } else {
              bool _2404 = (_2367 <= 0.0031308000907301903f);
              bool _2405 = (_2368 <= 0.0031308000907301903f);
              bool _2406 = (_2369 <= 0.0031308000907301903f);
              float _2407 = _2367 * 12.920000076293945f;
              float _2408 = _2368 * 12.920000076293945f;
              float _2409 = _2369 * 12.920000076293945f;
              float _2410 = abs(_2367);
              float _2411 = abs(_2368);
              float _2412 = abs(_2369);
              float _2413 = log2(_2410);
              float _2414 = log2(_2411);
              float _2415 = log2(_2412);
              float _2416 = _2413 * 0.4166666567325592f;
              float _2417 = _2414 * 0.4166666567325592f;
              float _2418 = _2415 * 0.4166666567325592f;
              float _2419 = exp2(_2416);
              float _2420 = exp2(_2417);
              float _2421 = exp2(_2418);
              float _2422 = _2419 * 1.0549999475479126f;
              float _2423 = _2420 * 1.0549999475479126f;
              float _2424 = _2421 * 1.0549999475479126f;
              float _2425 = _2422 + -0.054999999701976776f;
              float _2426 = _2423 + -0.054999999701976776f;
              float _2427 = _2424 + -0.054999999701976776f;
              float _2428 = select(_2404, _2407, _2425);
              float _2429 = select(_2405, _2408, _2426);
              float _2430 = select(_2406, _2409, _2427);
              _2432 = _2428;
              _2433 = _2429;
              _2434 = _2430;
            }
          } else {
            _2432 = _2367;
            _2433 = _2368;
            _2434 = _2369;
          }
          float _2435 = (COM_128[2].InputLutSettings_000) * _2432;
          float _2436 = (COM_128[2].InputLutSettings_000) * _2433;
          float _2437 = (COM_128[2].InputLutSettings_000) * _2434;
          float _2439 = _2435 + (COM_128[2].InputLutSettings_004);
          float _2440 = _2436 + (COM_128[2].InputLutSettings_004);
          float _2441 = _2437 + (COM_128[2].InputLutSettings_004);
          float4 _2443 = t0[2u].SampleLevel(s0, float3(_2439, _2440, _2441), 0.0f);
          bool _2447 = (_2345 == 0);
          if (!_2447) {
            bool _2449 = (_2345 == 1);
            if (!_2449) {
              bool _2451 = (_2345 == 2);
              if (_2451) {
                bool _2453 = (_2443.x > 0.1496579945087433f);
                bool _2454 = (_2443.y > 0.1496579945087433f);
                bool _2455 = (_2443.z > 0.1496579945087433f);
                float _2456 = _2443.x + -0.3855369985103607f;
                float _2457 = _2443.y + -0.3855369985103607f;
                float _2458 = _2443.z + -0.3855369985103607f;
                float _2459 = _2456 * 13.438764572143555f;
                float _2460 = _2457 * 13.438764572143555f;
                float _2461 = _2458 * 13.438764572143555f;
                float _2462 = exp2(_2459);
                float _2463 = exp2(_2460);
                float _2464 = exp2(_2461);
                float _2465 = _2462 + -2.0f;
                float _2466 = _2463 + -2.0f;
                float _2467 = _2464 + -2.0f;
                float _2468 = _2465 * 0.17999999225139618f;
                float _2469 = _2466 * 0.17999999225139618f;
                float _2470 = _2467 * 0.17999999225139618f;
                float _2471 = _2443.x + -0.09280899912118912f;
                float _2472 = _2443.y + -0.09280899912118912f;
                float _2473 = _2443.z + -0.09280899912118912f;
                float _2474 = _2471 * 0.1863010972738266f;
                float _2475 = _2472 * 0.1863010972738266f;
                float _2476 = _2473 * 0.1863010972738266f;
                float _2477 = select(_2453, _2468, _2474);
                float _2478 = select(_2454, _2469, _2475);
                float _2479 = select(_2455, _2470, _2476);
                _2509 = _2477;
                _2510 = _2478;
                _2511 = _2479;
              } else {
                _2509 = _2443.x;
                _2510 = _2443.y;
                _2511 = _2443.z;
              }
            } else {
              bool _2481 = (_2443.x <= 0.040449999272823334f);
              bool _2482 = (_2443.y <= 0.040449999272823334f);
              bool _2483 = (_2443.z <= 0.040449999272823334f);
              float _2484 = _2443.x * 0.07739938050508499f;
              float _2485 = _2443.y * 0.07739938050508499f;
              float _2486 = _2443.z * 0.07739938050508499f;
              float _2487 = _2443.x + 0.054999999701976776f;
              float _2488 = _2443.y + 0.054999999701976776f;
              float _2489 = _2443.z + 0.054999999701976776f;
              float _2490 = _2487 * 0.9478673338890076f;
              float _2491 = _2488 * 0.9478673338890076f;
              float _2492 = _2489 * 0.9478673338890076f;
              float _2493 = abs(_2490);
              float _2494 = abs(_2491);
              float _2495 = abs(_2492);
              float _2496 = log2(_2493);
              float _2497 = log2(_2494);
              float _2498 = log2(_2495);
              float _2499 = _2496 * 2.4000000953674316f;
              float _2500 = _2497 * 2.4000000953674316f;
              float _2501 = _2498 * 2.4000000953674316f;
              float _2502 = exp2(_2499);
              float _2503 = exp2(_2500);
              float _2504 = exp2(_2501);
              float _2505 = select(_2481, _2484, _2502);
              float _2506 = select(_2482, _2485, _2503);
              float _2507 = select(_2483, _2486, _2504);
              _2509 = _2505;
              _2510 = _2506;
              _2511 = _2507;
            }
          } else {
            _2509 = _2443.x;
            _2510 = _2443.y;
            _2511 = _2443.z;
          }
          float _2512 = _2509 / _2366;
          float _2513 = _2510 / _2366;
          float _2514 = _2511 / _2366;
          _2516 = _2512;
          _2517 = _2513;
          _2518 = _2514;
        } else {
          _2516 = _1938;
          _2517 = _1939;
          _2518 = _1940;
        }
        float _2521 = (COM_128[2].InputLutSettings_008) * _2516;
        float _2522 = (COM_128[2].InputLutSettings_008) * _2517;
        float _2523 = (COM_128[2].InputLutSettings_008) * _2518;
        float _2524 = _2521 + _2330;
        float _2525 = _2522 + _2331;
        float _2526 = _2523 + _2332;
        _2528 = _2524;
        _2529 = _2525;
        _2530 = _2526;
      } else {
        _2528 = _2330;
        _2529 = _2331;
        _2530 = _2332;
      }
      bool _2533 = ((uint)COM_256 > (uint)3);
      if (_2533) {
        bool _2537 = ((COM_128[3].InputLutSettings_000) > 0.0f);
        if (_2537) {
          int _2541 = (COM_128[3].InputLutSettings_012) & 15;
          int _2542 = (uint)((int)(COM_128[3].InputLutSettings_012)) >> 4;
          int _2543 = _2542 & 15;
          bool _2544 = ((uint)_2541 < (uint)2);
          if (_2544) {
            float _2546 = max(_1938, _1939);
            float _2547 = max(_2546, _1940);
            float _2548 = max(_2547, 9.999999974752427e-07f);
            float _2549 = _2548 * 1.9047620296478271f;
            float _2550 = 5.809524059295654f - _2549;
            float _2551 = _2550 * _2548;
            float _2552 = _2551 + -0.42976200580596924f;
            float _2553 = _2552 * 0.25f;
            float _2554 = 1.0f - _2548;
            float _2555 = abs(_2554);
            bool _2556 = (_2555 < 0.5249999761581421f);
            float _2557 = saturate(_2548);
            float _2558 = select(_2556, _2553, _2557);
            float _2559 = _2558 / _2548;
            float _2560 = _2559 * _1938;
            float _2561 = _2559 * _1939;
            float _2562 = _2559 * _1940;
            _2564 = _2559;
            _2565 = _2560;
            _2566 = _2561;
            _2567 = _2562;
          } else {
            _2564 = 1.0f;
            _2565 = _1938;
            _2566 = _1939;
            _2567 = _1940;
          }
          bool _2568 = (_2541 == 0);
          if (!_2568) {
            bool _2570 = (_2541 == 1);
            if (!_2570) {
              bool _2572 = (_2541 == 2);
              if (_2572) {
                bool _2574 = (_2565 > 0.010591000318527222f);
                bool _2575 = (_2566 > 0.010591000318527222f);
                bool _2576 = (_2567 > 0.010591000318527222f);
                float _2577 = _2565 * 5.555555820465088f;
                float _2578 = _2566 * 5.555555820465088f;
                float _2579 = _2567 * 5.555555820465088f;
                float _2580 = _2577 + 0.052271999418735504f;
                float _2581 = _2578 + 0.052271999418735504f;
                float _2582 = _2579 + 0.052271999418735504f;
                float _2583 = log2(_2580);
                float _2584 = log2(_2581);
                float _2585 = log2(_2582);
                float _2586 = _2583 * 0.07441160827875137f;
                float _2587 = _2584 * 0.07441160827875137f;
                float _2588 = _2585 * 0.07441160827875137f;
                float _2589 = _2586 + 0.3855369985103607f;
                float _2590 = _2587 + 0.3855369985103607f;
                float _2591 = _2588 + 0.3855369985103607f;
                float _2592 = _2565 * 5.367654800415039f;
                float _2593 = _2566 * 5.367654800415039f;
                float _2594 = _2567 * 5.367654800415039f;
                float _2595 = _2592 + 0.09280899912118912f;
                float _2596 = _2593 + 0.09280899912118912f;
                float _2597 = _2594 + 0.09280899912118912f;
                float _2598 = select(_2574, _2589, _2595);
                float _2599 = select(_2575, _2590, _2596);
                float _2600 = select(_2576, _2591, _2597);
                _2630 = _2598;
                _2631 = _2599;
                _2632 = _2600;
              } else {
                _2630 = _2565;
                _2631 = _2566;
                _2632 = _2567;
              }
            } else {
              bool _2602 = (_2565 <= 0.0031308000907301903f);
              bool _2603 = (_2566 <= 0.0031308000907301903f);
              bool _2604 = (_2567 <= 0.0031308000907301903f);
              float _2605 = _2565 * 12.920000076293945f;
              float _2606 = _2566 * 12.920000076293945f;
              float _2607 = _2567 * 12.920000076293945f;
              float _2608 = abs(_2565);
              float _2609 = abs(_2566);
              float _2610 = abs(_2567);
              float _2611 = log2(_2608);
              float _2612 = log2(_2609);
              float _2613 = log2(_2610);
              float _2614 = _2611 * 0.4166666567325592f;
              float _2615 = _2612 * 0.4166666567325592f;
              float _2616 = _2613 * 0.4166666567325592f;
              float _2617 = exp2(_2614);
              float _2618 = exp2(_2615);
              float _2619 = exp2(_2616);
              float _2620 = _2617 * 1.0549999475479126f;
              float _2621 = _2618 * 1.0549999475479126f;
              float _2622 = _2619 * 1.0549999475479126f;
              float _2623 = _2620 + -0.054999999701976776f;
              float _2624 = _2621 + -0.054999999701976776f;
              float _2625 = _2622 + -0.054999999701976776f;
              float _2626 = select(_2602, _2605, _2623);
              float _2627 = select(_2603, _2606, _2624);
              float _2628 = select(_2604, _2607, _2625);
              _2630 = _2626;
              _2631 = _2627;
              _2632 = _2628;
            }
          } else {
            _2630 = _2565;
            _2631 = _2566;
            _2632 = _2567;
          }
          float _2633 = (COM_128[3].InputLutSettings_000) * _2630;
          float _2634 = (COM_128[3].InputLutSettings_000) * _2631;
          float _2635 = (COM_128[3].InputLutSettings_000) * _2632;
          float _2637 = _2633 + (COM_128[3].InputLutSettings_004);
          float _2638 = _2634 + (COM_128[3].InputLutSettings_004);
          float _2639 = _2635 + (COM_128[3].InputLutSettings_004);
          float4 _2641 = t0[3u].SampleLevel(s0, float3(_2637, _2638, _2639), 0.0f);
          bool _2645 = (_2543 == 0);
          if (!_2645) {
            bool _2647 = (_2543 == 1);
            if (!_2647) {
              bool _2649 = (_2543 == 2);
              if (_2649) {
                bool _2651 = (_2641.x > 0.1496579945087433f);
                bool _2652 = (_2641.y > 0.1496579945087433f);
                bool _2653 = (_2641.z > 0.1496579945087433f);
                float _2654 = _2641.x + -0.3855369985103607f;
                float _2655 = _2641.y + -0.3855369985103607f;
                float _2656 = _2641.z + -0.3855369985103607f;
                float _2657 = _2654 * 13.438764572143555f;
                float _2658 = _2655 * 13.438764572143555f;
                float _2659 = _2656 * 13.438764572143555f;
                float _2660 = exp2(_2657);
                float _2661 = exp2(_2658);
                float _2662 = exp2(_2659);
                float _2663 = _2660 + -2.0f;
                float _2664 = _2661 + -2.0f;
                float _2665 = _2662 + -2.0f;
                float _2666 = _2663 * 0.17999999225139618f;
                float _2667 = _2664 * 0.17999999225139618f;
                float _2668 = _2665 * 0.17999999225139618f;
                float _2669 = _2641.x + -0.09280899912118912f;
                float _2670 = _2641.y + -0.09280899912118912f;
                float _2671 = _2641.z + -0.09280899912118912f;
                float _2672 = _2669 * 0.1863010972738266f;
                float _2673 = _2670 * 0.1863010972738266f;
                float _2674 = _2671 * 0.1863010972738266f;
                float _2675 = select(_2651, _2666, _2672);
                float _2676 = select(_2652, _2667, _2673);
                float _2677 = select(_2653, _2668, _2674);
                _2707 = _2675;
                _2708 = _2676;
                _2709 = _2677;
              } else {
                _2707 = _2641.x;
                _2708 = _2641.y;
                _2709 = _2641.z;
              }
            } else {
              bool _2679 = (_2641.x <= 0.040449999272823334f);
              bool _2680 = (_2641.y <= 0.040449999272823334f);
              bool _2681 = (_2641.z <= 0.040449999272823334f);
              float _2682 = _2641.x * 0.07739938050508499f;
              float _2683 = _2641.y * 0.07739938050508499f;
              float _2684 = _2641.z * 0.07739938050508499f;
              float _2685 = _2641.x + 0.054999999701976776f;
              float _2686 = _2641.y + 0.054999999701976776f;
              float _2687 = _2641.z + 0.054999999701976776f;
              float _2688 = _2685 * 0.9478673338890076f;
              float _2689 = _2686 * 0.9478673338890076f;
              float _2690 = _2687 * 0.9478673338890076f;
              float _2691 = abs(_2688);
              float _2692 = abs(_2689);
              float _2693 = abs(_2690);
              float _2694 = log2(_2691);
              float _2695 = log2(_2692);
              float _2696 = log2(_2693);
              float _2697 = _2694 * 2.4000000953674316f;
              float _2698 = _2695 * 2.4000000953674316f;
              float _2699 = _2696 * 2.4000000953674316f;
              float _2700 = exp2(_2697);
              float _2701 = exp2(_2698);
              float _2702 = exp2(_2699);
              float _2703 = select(_2679, _2682, _2700);
              float _2704 = select(_2680, _2683, _2701);
              float _2705 = select(_2681, _2684, _2702);
              _2707 = _2703;
              _2708 = _2704;
              _2709 = _2705;
            }
          } else {
            _2707 = _2641.x;
            _2708 = _2641.y;
            _2709 = _2641.z;
          }
          float _2710 = _2707 / _2564;
          float _2711 = _2708 / _2564;
          float _2712 = _2709 / _2564;
          _2714 = _2710;
          _2715 = _2711;
          _2716 = _2712;
        } else {
          _2714 = _1938;
          _2715 = _1939;
          _2716 = _1940;
        }
        float _2719 = (COM_128[3].InputLutSettings_008) * _2714;
        float _2720 = (COM_128[3].InputLutSettings_008) * _2715;
        float _2721 = (COM_128[3].InputLutSettings_008) * _2716;
        float _2722 = _2719 + _2528;
        float _2723 = _2720 + _2529;
        float _2724 = _2721 + _2530;
        _2726 = _2722;
        _2727 = _2723;
        _2728 = _2724;
      } else {
        _2726 = _2528;
        _2727 = _2529;
        _2728 = _2530;
      }
      bool _2731 = ((uint)COM_256 > (uint)4);
      if (_2731) {
        bool _2735 = ((COM_128[4].InputLutSettings_000) > 0.0f);
        if (_2735) {
          int _2739 = (COM_128[4].InputLutSettings_012) & 15;
          int _2740 = (uint)((int)(COM_128[4].InputLutSettings_012)) >> 4;
          int _2741 = _2740 & 15;
          bool _2742 = ((uint)_2739 < (uint)2);
          if (_2742) {
            float _2744 = max(_1938, _1939);
            float _2745 = max(_2744, _1940);
            float _2746 = max(_2745, 9.999999974752427e-07f);
            float _2747 = _2746 * 1.9047620296478271f;
            float _2748 = 5.809524059295654f - _2747;
            float _2749 = _2748 * _2746;
            float _2750 = _2749 + -0.42976200580596924f;
            float _2751 = _2750 * 0.25f;
            float _2752 = 1.0f - _2746;
            float _2753 = abs(_2752);
            bool _2754 = (_2753 < 0.5249999761581421f);
            float _2755 = saturate(_2746);
            float _2756 = select(_2754, _2751, _2755);
            float _2757 = _2756 / _2746;
            float _2758 = _2757 * _1938;
            float _2759 = _2757 * _1939;
            float _2760 = _2757 * _1940;
            _2762 = _2757;
            _2763 = _2758;
            _2764 = _2759;
            _2765 = _2760;
          } else {
            _2762 = 1.0f;
            _2763 = _1938;
            _2764 = _1939;
            _2765 = _1940;
          }
          bool _2766 = (_2739 == 0);
          if (!_2766) {
            bool _2768 = (_2739 == 1);
            if (!_2768) {
              bool _2770 = (_2739 == 2);
              if (_2770) {
                bool _2772 = (_2763 > 0.010591000318527222f);
                bool _2773 = (_2764 > 0.010591000318527222f);
                bool _2774 = (_2765 > 0.010591000318527222f);
                float _2775 = _2763 * 5.555555820465088f;
                float _2776 = _2764 * 5.555555820465088f;
                float _2777 = _2765 * 5.555555820465088f;
                float _2778 = _2775 + 0.052271999418735504f;
                float _2779 = _2776 + 0.052271999418735504f;
                float _2780 = _2777 + 0.052271999418735504f;
                float _2781 = log2(_2778);
                float _2782 = log2(_2779);
                float _2783 = log2(_2780);
                float _2784 = _2781 * 0.07441160827875137f;
                float _2785 = _2782 * 0.07441160827875137f;
                float _2786 = _2783 * 0.07441160827875137f;
                float _2787 = _2784 + 0.3855369985103607f;
                float _2788 = _2785 + 0.3855369985103607f;
                float _2789 = _2786 + 0.3855369985103607f;
                float _2790 = _2763 * 5.367654800415039f;
                float _2791 = _2764 * 5.367654800415039f;
                float _2792 = _2765 * 5.367654800415039f;
                float _2793 = _2790 + 0.09280899912118912f;
                float _2794 = _2791 + 0.09280899912118912f;
                float _2795 = _2792 + 0.09280899912118912f;
                float _2796 = select(_2772, _2787, _2793);
                float _2797 = select(_2773, _2788, _2794);
                float _2798 = select(_2774, _2789, _2795);
                _2828 = _2796;
                _2829 = _2797;
                _2830 = _2798;
              } else {
                _2828 = _2763;
                _2829 = _2764;
                _2830 = _2765;
              }
            } else {
              bool _2800 = (_2763 <= 0.0031308000907301903f);
              bool _2801 = (_2764 <= 0.0031308000907301903f);
              bool _2802 = (_2765 <= 0.0031308000907301903f);
              float _2803 = _2763 * 12.920000076293945f;
              float _2804 = _2764 * 12.920000076293945f;
              float _2805 = _2765 * 12.920000076293945f;
              float _2806 = abs(_2763);
              float _2807 = abs(_2764);
              float _2808 = abs(_2765);
              float _2809 = log2(_2806);
              float _2810 = log2(_2807);
              float _2811 = log2(_2808);
              float _2812 = _2809 * 0.4166666567325592f;
              float _2813 = _2810 * 0.4166666567325592f;
              float _2814 = _2811 * 0.4166666567325592f;
              float _2815 = exp2(_2812);
              float _2816 = exp2(_2813);
              float _2817 = exp2(_2814);
              float _2818 = _2815 * 1.0549999475479126f;
              float _2819 = _2816 * 1.0549999475479126f;
              float _2820 = _2817 * 1.0549999475479126f;
              float _2821 = _2818 + -0.054999999701976776f;
              float _2822 = _2819 + -0.054999999701976776f;
              float _2823 = _2820 + -0.054999999701976776f;
              float _2824 = select(_2800, _2803, _2821);
              float _2825 = select(_2801, _2804, _2822);
              float _2826 = select(_2802, _2805, _2823);
              _2828 = _2824;
              _2829 = _2825;
              _2830 = _2826;
            }
          } else {
            _2828 = _2763;
            _2829 = _2764;
            _2830 = _2765;
          }
          float _2831 = (COM_128[4].InputLutSettings_000) * _2828;
          float _2832 = (COM_128[4].InputLutSettings_000) * _2829;
          float _2833 = (COM_128[4].InputLutSettings_000) * _2830;
          float _2835 = _2831 + (COM_128[4].InputLutSettings_004);
          float _2836 = _2832 + (COM_128[4].InputLutSettings_004);
          float _2837 = _2833 + (COM_128[4].InputLutSettings_004);
          float4 _2839 = t0[4u].SampleLevel(s0, float3(_2835, _2836, _2837), 0.0f);
          bool _2843 = (_2741 == 0);
          if (!_2843) {
            bool _2845 = (_2741 == 1);
            if (!_2845) {
              bool _2847 = (_2741 == 2);
              if (_2847) {
                bool _2849 = (_2839.x > 0.1496579945087433f);
                bool _2850 = (_2839.y > 0.1496579945087433f);
                bool _2851 = (_2839.z > 0.1496579945087433f);
                float _2852 = _2839.x + -0.3855369985103607f;
                float _2853 = _2839.y + -0.3855369985103607f;
                float _2854 = _2839.z + -0.3855369985103607f;
                float _2855 = _2852 * 13.438764572143555f;
                float _2856 = _2853 * 13.438764572143555f;
                float _2857 = _2854 * 13.438764572143555f;
                float _2858 = exp2(_2855);
                float _2859 = exp2(_2856);
                float _2860 = exp2(_2857);
                float _2861 = _2858 + -2.0f;
                float _2862 = _2859 + -2.0f;
                float _2863 = _2860 + -2.0f;
                float _2864 = _2861 * 0.17999999225139618f;
                float _2865 = _2862 * 0.17999999225139618f;
                float _2866 = _2863 * 0.17999999225139618f;
                float _2867 = _2839.x + -0.09280899912118912f;
                float _2868 = _2839.y + -0.09280899912118912f;
                float _2869 = _2839.z + -0.09280899912118912f;
                float _2870 = _2867 * 0.1863010972738266f;
                float _2871 = _2868 * 0.1863010972738266f;
                float _2872 = _2869 * 0.1863010972738266f;
                float _2873 = select(_2849, _2864, _2870);
                float _2874 = select(_2850, _2865, _2871);
                float _2875 = select(_2851, _2866, _2872);
                _2905 = _2873;
                _2906 = _2874;
                _2907 = _2875;
              } else {
                _2905 = _2839.x;
                _2906 = _2839.y;
                _2907 = _2839.z;
              }
            } else {
              bool _2877 = (_2839.x <= 0.040449999272823334f);
              bool _2878 = (_2839.y <= 0.040449999272823334f);
              bool _2879 = (_2839.z <= 0.040449999272823334f);
              float _2880 = _2839.x * 0.07739938050508499f;
              float _2881 = _2839.y * 0.07739938050508499f;
              float _2882 = _2839.z * 0.07739938050508499f;
              float _2883 = _2839.x + 0.054999999701976776f;
              float _2884 = _2839.y + 0.054999999701976776f;
              float _2885 = _2839.z + 0.054999999701976776f;
              float _2886 = _2883 * 0.9478673338890076f;
              float _2887 = _2884 * 0.9478673338890076f;
              float _2888 = _2885 * 0.9478673338890076f;
              float _2889 = abs(_2886);
              float _2890 = abs(_2887);
              float _2891 = abs(_2888);
              float _2892 = log2(_2889);
              float _2893 = log2(_2890);
              float _2894 = log2(_2891);
              float _2895 = _2892 * 2.4000000953674316f;
              float _2896 = _2893 * 2.4000000953674316f;
              float _2897 = _2894 * 2.4000000953674316f;
              float _2898 = exp2(_2895);
              float _2899 = exp2(_2896);
              float _2900 = exp2(_2897);
              float _2901 = select(_2877, _2880, _2898);
              float _2902 = select(_2878, _2881, _2899);
              float _2903 = select(_2879, _2882, _2900);
              _2905 = _2901;
              _2906 = _2902;
              _2907 = _2903;
            }
          } else {
            _2905 = _2839.x;
            _2906 = _2839.y;
            _2907 = _2839.z;
          }
          float _2908 = _2905 / _2762;
          float _2909 = _2906 / _2762;
          float _2910 = _2907 / _2762;
          _2912 = _2908;
          _2913 = _2909;
          _2914 = _2910;
        } else {
          _2912 = _1938;
          _2913 = _1939;
          _2914 = _1940;
        }
        float _2917 = (COM_128[4].InputLutSettings_008) * _2912;
        float _2918 = (COM_128[4].InputLutSettings_008) * _2913;
        float _2919 = (COM_128[4].InputLutSettings_008) * _2914;
        float _2920 = _2917 + _2726;
        float _2921 = _2918 + _2727;
        float _2922 = _2919 + _2728;
        _2924 = _2920;
        _2925 = _2921;
        _2926 = _2922;
      } else {
        _2924 = _2726;
        _2925 = _2727;
        _2926 = _2728;
      }
      bool _2929 = ((uint)COM_256 > (uint)5);
      if (_2929) {
        bool _2933 = ((COM_128[5].InputLutSettings_000) > 0.0f);
        if (_2933) {
          int _2937 = (COM_128[5].InputLutSettings_012) & 15;
          int _2938 = (uint)((int)(COM_128[5].InputLutSettings_012)) >> 4;
          int _2939 = _2938 & 15;
          bool _2940 = ((uint)_2937 < (uint)2);
          if (_2940) {
            float _2942 = max(_1938, _1939);
            float _2943 = max(_2942, _1940);
            float _2944 = max(_2943, 9.999999974752427e-07f);
            float _2945 = _2944 * 1.9047620296478271f;
            float _2946 = 5.809524059295654f - _2945;
            float _2947 = _2946 * _2944;
            float _2948 = _2947 + -0.42976200580596924f;
            float _2949 = _2948 * 0.25f;
            float _2950 = 1.0f - _2944;
            float _2951 = abs(_2950);
            bool _2952 = (_2951 < 0.5249999761581421f);
            float _2953 = saturate(_2944);
            float _2954 = select(_2952, _2949, _2953);
            float _2955 = _2954 / _2944;
            float _2956 = _2955 * _1938;
            float _2957 = _2955 * _1939;
            float _2958 = _2955 * _1940;
            _2960 = _2955;
            _2961 = _2956;
            _2962 = _2957;
            _2963 = _2958;
          } else {
            _2960 = 1.0f;
            _2961 = _1938;
            _2962 = _1939;
            _2963 = _1940;
          }
          bool _2964 = (_2937 == 0);
          if (!_2964) {
            bool _2966 = (_2937 == 1);
            if (!_2966) {
              bool _2968 = (_2937 == 2);
              if (_2968) {
                bool _2970 = (_2961 > 0.010591000318527222f);
                bool _2971 = (_2962 > 0.010591000318527222f);
                bool _2972 = (_2963 > 0.010591000318527222f);
                float _2973 = _2961 * 5.555555820465088f;
                float _2974 = _2962 * 5.555555820465088f;
                float _2975 = _2963 * 5.555555820465088f;
                float _2976 = _2973 + 0.052271999418735504f;
                float _2977 = _2974 + 0.052271999418735504f;
                float _2978 = _2975 + 0.052271999418735504f;
                float _2979 = log2(_2976);
                float _2980 = log2(_2977);
                float _2981 = log2(_2978);
                float _2982 = _2979 * 0.07441160827875137f;
                float _2983 = _2980 * 0.07441160827875137f;
                float _2984 = _2981 * 0.07441160827875137f;
                float _2985 = _2982 + 0.3855369985103607f;
                float _2986 = _2983 + 0.3855369985103607f;
                float _2987 = _2984 + 0.3855369985103607f;
                float _2988 = _2961 * 5.367654800415039f;
                float _2989 = _2962 * 5.367654800415039f;
                float _2990 = _2963 * 5.367654800415039f;
                float _2991 = _2988 + 0.09280899912118912f;
                float _2992 = _2989 + 0.09280899912118912f;
                float _2993 = _2990 + 0.09280899912118912f;
                float _2994 = select(_2970, _2985, _2991);
                float _2995 = select(_2971, _2986, _2992);
                float _2996 = select(_2972, _2987, _2993);
                _3026 = _2994;
                _3027 = _2995;
                _3028 = _2996;
              } else {
                _3026 = _2961;
                _3027 = _2962;
                _3028 = _2963;
              }
            } else {
              bool _2998 = (_2961 <= 0.0031308000907301903f);
              bool _2999 = (_2962 <= 0.0031308000907301903f);
              bool _3000 = (_2963 <= 0.0031308000907301903f);
              float _3001 = _2961 * 12.920000076293945f;
              float _3002 = _2962 * 12.920000076293945f;
              float _3003 = _2963 * 12.920000076293945f;
              float _3004 = abs(_2961);
              float _3005 = abs(_2962);
              float _3006 = abs(_2963);
              float _3007 = log2(_3004);
              float _3008 = log2(_3005);
              float _3009 = log2(_3006);
              float _3010 = _3007 * 0.4166666567325592f;
              float _3011 = _3008 * 0.4166666567325592f;
              float _3012 = _3009 * 0.4166666567325592f;
              float _3013 = exp2(_3010);
              float _3014 = exp2(_3011);
              float _3015 = exp2(_3012);
              float _3016 = _3013 * 1.0549999475479126f;
              float _3017 = _3014 * 1.0549999475479126f;
              float _3018 = _3015 * 1.0549999475479126f;
              float _3019 = _3016 + -0.054999999701976776f;
              float _3020 = _3017 + -0.054999999701976776f;
              float _3021 = _3018 + -0.054999999701976776f;
              float _3022 = select(_2998, _3001, _3019);
              float _3023 = select(_2999, _3002, _3020);
              float _3024 = select(_3000, _3003, _3021);
              _3026 = _3022;
              _3027 = _3023;
              _3028 = _3024;
            }
          } else {
            _3026 = _2961;
            _3027 = _2962;
            _3028 = _2963;
          }
          float _3029 = (COM_128[5].InputLutSettings_000) * _3026;
          float _3030 = (COM_128[5].InputLutSettings_000) * _3027;
          float _3031 = (COM_128[5].InputLutSettings_000) * _3028;
          float _3033 = _3029 + (COM_128[5].InputLutSettings_004);
          float _3034 = _3030 + (COM_128[5].InputLutSettings_004);
          float _3035 = _3031 + (COM_128[5].InputLutSettings_004);
          float4 _3037 = t0[5u].SampleLevel(s0, float3(_3033, _3034, _3035), 0.0f);
          bool _3041 = (_2939 == 0);
          if (!_3041) {
            bool _3043 = (_2939 == 1);
            if (!_3043) {
              bool _3045 = (_2939 == 2);
              if (_3045) {
                bool _3047 = (_3037.x > 0.1496579945087433f);
                bool _3048 = (_3037.y > 0.1496579945087433f);
                bool _3049 = (_3037.z > 0.1496579945087433f);
                float _3050 = _3037.x + -0.3855369985103607f;
                float _3051 = _3037.y + -0.3855369985103607f;
                float _3052 = _3037.z + -0.3855369985103607f;
                float _3053 = _3050 * 13.438764572143555f;
                float _3054 = _3051 * 13.438764572143555f;
                float _3055 = _3052 * 13.438764572143555f;
                float _3056 = exp2(_3053);
                float _3057 = exp2(_3054);
                float _3058 = exp2(_3055);
                float _3059 = _3056 + -2.0f;
                float _3060 = _3057 + -2.0f;
                float _3061 = _3058 + -2.0f;
                float _3062 = _3059 * 0.17999999225139618f;
                float _3063 = _3060 * 0.17999999225139618f;
                float _3064 = _3061 * 0.17999999225139618f;
                float _3065 = _3037.x + -0.09280899912118912f;
                float _3066 = _3037.y + -0.09280899912118912f;
                float _3067 = _3037.z + -0.09280899912118912f;
                float _3068 = _3065 * 0.1863010972738266f;
                float _3069 = _3066 * 0.1863010972738266f;
                float _3070 = _3067 * 0.1863010972738266f;
                float _3071 = select(_3047, _3062, _3068);
                float _3072 = select(_3048, _3063, _3069);
                float _3073 = select(_3049, _3064, _3070);
                _3103 = _3071;
                _3104 = _3072;
                _3105 = _3073;
              } else {
                _3103 = _3037.x;
                _3104 = _3037.y;
                _3105 = _3037.z;
              }
            } else {
              bool _3075 = (_3037.x <= 0.040449999272823334f);
              bool _3076 = (_3037.y <= 0.040449999272823334f);
              bool _3077 = (_3037.z <= 0.040449999272823334f);
              float _3078 = _3037.x * 0.07739938050508499f;
              float _3079 = _3037.y * 0.07739938050508499f;
              float _3080 = _3037.z * 0.07739938050508499f;
              float _3081 = _3037.x + 0.054999999701976776f;
              float _3082 = _3037.y + 0.054999999701976776f;
              float _3083 = _3037.z + 0.054999999701976776f;
              float _3084 = _3081 * 0.9478673338890076f;
              float _3085 = _3082 * 0.9478673338890076f;
              float _3086 = _3083 * 0.9478673338890076f;
              float _3087 = abs(_3084);
              float _3088 = abs(_3085);
              float _3089 = abs(_3086);
              float _3090 = log2(_3087);
              float _3091 = log2(_3088);
              float _3092 = log2(_3089);
              float _3093 = _3090 * 2.4000000953674316f;
              float _3094 = _3091 * 2.4000000953674316f;
              float _3095 = _3092 * 2.4000000953674316f;
              float _3096 = exp2(_3093);
              float _3097 = exp2(_3094);
              float _3098 = exp2(_3095);
              float _3099 = select(_3075, _3078, _3096);
              float _3100 = select(_3076, _3079, _3097);
              float _3101 = select(_3077, _3080, _3098);
              _3103 = _3099;
              _3104 = _3100;
              _3105 = _3101;
            }
          } else {
            _3103 = _3037.x;
            _3104 = _3037.y;
            _3105 = _3037.z;
          }
          float _3106 = _3103 / _2960;
          float _3107 = _3104 / _2960;
          float _3108 = _3105 / _2960;
          _3110 = _3106;
          _3111 = _3107;
          _3112 = _3108;
        } else {
          _3110 = _1938;
          _3111 = _1939;
          _3112 = _1940;
        }
        float _3115 = (COM_128[5].InputLutSettings_008) * _3110;
        float _3116 = (COM_128[5].InputLutSettings_008) * _3111;
        float _3117 = (COM_128[5].InputLutSettings_008) * _3112;
        float _3118 = _3115 + _2924;
        float _3119 = _3116 + _2925;
        float _3120 = _3117 + _2926;
        _3122 = _3118;
        _3123 = _3119;
        _3124 = _3120;
      } else {
        _3122 = _2924;
        _3123 = _2925;
        _3124 = _2926;
      }
      bool _3127 = ((uint)COM_256 > (uint)6);
      if (_3127) {
        bool _3131 = ((COM_128[6].InputLutSettings_000) > 0.0f);
        if (_3131) {
          int _3135 = (COM_128[6].InputLutSettings_012) & 15;
          int _3136 = (uint)((int)(COM_128[6].InputLutSettings_012)) >> 4;
          int _3137 = _3136 & 15;
          bool _3138 = ((uint)_3135 < (uint)2);
          if (_3138) {
            float _3140 = max(_1938, _1939);
            float _3141 = max(_3140, _1940);
            float _3142 = max(_3141, 9.999999974752427e-07f);
            float _3143 = _3142 * 1.9047620296478271f;
            float _3144 = 5.809524059295654f - _3143;
            float _3145 = _3144 * _3142;
            float _3146 = _3145 + -0.42976200580596924f;
            float _3147 = _3146 * 0.25f;
            float _3148 = 1.0f - _3142;
            float _3149 = abs(_3148);
            bool _3150 = (_3149 < 0.5249999761581421f);
            float _3151 = saturate(_3142);
            float _3152 = select(_3150, _3147, _3151);
            float _3153 = _3152 / _3142;
            float _3154 = _3153 * _1938;
            float _3155 = _3153 * _1939;
            float _3156 = _3153 * _1940;
            _3158 = _3153;
            _3159 = _3154;
            _3160 = _3155;
            _3161 = _3156;
          } else {
            _3158 = 1.0f;
            _3159 = _1938;
            _3160 = _1939;
            _3161 = _1940;
          }
          bool _3162 = (_3135 == 0);
          if (!_3162) {
            bool _3164 = (_3135 == 1);
            if (!_3164) {
              bool _3166 = (_3135 == 2);
              if (_3166) {
                bool _3168 = (_3159 > 0.010591000318527222f);
                bool _3169 = (_3160 > 0.010591000318527222f);
                bool _3170 = (_3161 > 0.010591000318527222f);
                float _3171 = _3159 * 5.555555820465088f;
                float _3172 = _3160 * 5.555555820465088f;
                float _3173 = _3161 * 5.555555820465088f;
                float _3174 = _3171 + 0.052271999418735504f;
                float _3175 = _3172 + 0.052271999418735504f;
                float _3176 = _3173 + 0.052271999418735504f;
                float _3177 = log2(_3174);
                float _3178 = log2(_3175);
                float _3179 = log2(_3176);
                float _3180 = _3177 * 0.07441160827875137f;
                float _3181 = _3178 * 0.07441160827875137f;
                float _3182 = _3179 * 0.07441160827875137f;
                float _3183 = _3180 + 0.3855369985103607f;
                float _3184 = _3181 + 0.3855369985103607f;
                float _3185 = _3182 + 0.3855369985103607f;
                float _3186 = _3159 * 5.367654800415039f;
                float _3187 = _3160 * 5.367654800415039f;
                float _3188 = _3161 * 5.367654800415039f;
                float _3189 = _3186 + 0.09280899912118912f;
                float _3190 = _3187 + 0.09280899912118912f;
                float _3191 = _3188 + 0.09280899912118912f;
                float _3192 = select(_3168, _3183, _3189);
                float _3193 = select(_3169, _3184, _3190);
                float _3194 = select(_3170, _3185, _3191);
                _3224 = _3192;
                _3225 = _3193;
                _3226 = _3194;
              } else {
                _3224 = _3159;
                _3225 = _3160;
                _3226 = _3161;
              }
            } else {
              bool _3196 = (_3159 <= 0.0031308000907301903f);
              bool _3197 = (_3160 <= 0.0031308000907301903f);
              bool _3198 = (_3161 <= 0.0031308000907301903f);
              float _3199 = _3159 * 12.920000076293945f;
              float _3200 = _3160 * 12.920000076293945f;
              float _3201 = _3161 * 12.920000076293945f;
              float _3202 = abs(_3159);
              float _3203 = abs(_3160);
              float _3204 = abs(_3161);
              float _3205 = log2(_3202);
              float _3206 = log2(_3203);
              float _3207 = log2(_3204);
              float _3208 = _3205 * 0.4166666567325592f;
              float _3209 = _3206 * 0.4166666567325592f;
              float _3210 = _3207 * 0.4166666567325592f;
              float _3211 = exp2(_3208);
              float _3212 = exp2(_3209);
              float _3213 = exp2(_3210);
              float _3214 = _3211 * 1.0549999475479126f;
              float _3215 = _3212 * 1.0549999475479126f;
              float _3216 = _3213 * 1.0549999475479126f;
              float _3217 = _3214 + -0.054999999701976776f;
              float _3218 = _3215 + -0.054999999701976776f;
              float _3219 = _3216 + -0.054999999701976776f;
              float _3220 = select(_3196, _3199, _3217);
              float _3221 = select(_3197, _3200, _3218);
              float _3222 = select(_3198, _3201, _3219);
              _3224 = _3220;
              _3225 = _3221;
              _3226 = _3222;
            }
          } else {
            _3224 = _3159;
            _3225 = _3160;
            _3226 = _3161;
          }
          float _3227 = (COM_128[6].InputLutSettings_000) * _3224;
          float _3228 = (COM_128[6].InputLutSettings_000) * _3225;
          float _3229 = (COM_128[6].InputLutSettings_000) * _3226;
          float _3231 = _3227 + (COM_128[6].InputLutSettings_004);
          float _3232 = _3228 + (COM_128[6].InputLutSettings_004);
          float _3233 = _3229 + (COM_128[6].InputLutSettings_004);
          float4 _3235 = t0[6u].SampleLevel(s0, float3(_3231, _3232, _3233), 0.0f);
          bool _3239 = (_3137 == 0);
          if (!_3239) {
            bool _3241 = (_3137 == 1);
            if (!_3241) {
              bool _3243 = (_3137 == 2);
              if (_3243) {
                bool _3245 = (_3235.x > 0.1496579945087433f);
                bool _3246 = (_3235.y > 0.1496579945087433f);
                bool _3247 = (_3235.z > 0.1496579945087433f);
                float _3248 = _3235.x + -0.3855369985103607f;
                float _3249 = _3235.y + -0.3855369985103607f;
                float _3250 = _3235.z + -0.3855369985103607f;
                float _3251 = _3248 * 13.438764572143555f;
                float _3252 = _3249 * 13.438764572143555f;
                float _3253 = _3250 * 13.438764572143555f;
                float _3254 = exp2(_3251);
                float _3255 = exp2(_3252);
                float _3256 = exp2(_3253);
                float _3257 = _3254 + -2.0f;
                float _3258 = _3255 + -2.0f;
                float _3259 = _3256 + -2.0f;
                float _3260 = _3257 * 0.17999999225139618f;
                float _3261 = _3258 * 0.17999999225139618f;
                float _3262 = _3259 * 0.17999999225139618f;
                float _3263 = _3235.x + -0.09280899912118912f;
                float _3264 = _3235.y + -0.09280899912118912f;
                float _3265 = _3235.z + -0.09280899912118912f;
                float _3266 = _3263 * 0.1863010972738266f;
                float _3267 = _3264 * 0.1863010972738266f;
                float _3268 = _3265 * 0.1863010972738266f;
                float _3269 = select(_3245, _3260, _3266);
                float _3270 = select(_3246, _3261, _3267);
                float _3271 = select(_3247, _3262, _3268);
                _3301 = _3269;
                _3302 = _3270;
                _3303 = _3271;
              } else {
                _3301 = _3235.x;
                _3302 = _3235.y;
                _3303 = _3235.z;
              }
            } else {
              bool _3273 = (_3235.x <= 0.040449999272823334f);
              bool _3274 = (_3235.y <= 0.040449999272823334f);
              bool _3275 = (_3235.z <= 0.040449999272823334f);
              float _3276 = _3235.x * 0.07739938050508499f;
              float _3277 = _3235.y * 0.07739938050508499f;
              float _3278 = _3235.z * 0.07739938050508499f;
              float _3279 = _3235.x + 0.054999999701976776f;
              float _3280 = _3235.y + 0.054999999701976776f;
              float _3281 = _3235.z + 0.054999999701976776f;
              float _3282 = _3279 * 0.9478673338890076f;
              float _3283 = _3280 * 0.9478673338890076f;
              float _3284 = _3281 * 0.9478673338890076f;
              float _3285 = abs(_3282);
              float _3286 = abs(_3283);
              float _3287 = abs(_3284);
              float _3288 = log2(_3285);
              float _3289 = log2(_3286);
              float _3290 = log2(_3287);
              float _3291 = _3288 * 2.4000000953674316f;
              float _3292 = _3289 * 2.4000000953674316f;
              float _3293 = _3290 * 2.4000000953674316f;
              float _3294 = exp2(_3291);
              float _3295 = exp2(_3292);
              float _3296 = exp2(_3293);
              float _3297 = select(_3273, _3276, _3294);
              float _3298 = select(_3274, _3277, _3295);
              float _3299 = select(_3275, _3278, _3296);
              _3301 = _3297;
              _3302 = _3298;
              _3303 = _3299;
            }
          } else {
            _3301 = _3235.x;
            _3302 = _3235.y;
            _3303 = _3235.z;
          }
          float _3304 = _3301 / _3158;
          float _3305 = _3302 / _3158;
          float _3306 = _3303 / _3158;
          _3308 = _3304;
          _3309 = _3305;
          _3310 = _3306;
        } else {
          _3308 = _1938;
          _3309 = _1939;
          _3310 = _1940;
        }
        float _3313 = (COM_128[6].InputLutSettings_008) * _3308;
        float _3314 = (COM_128[6].InputLutSettings_008) * _3309;
        float _3315 = (COM_128[6].InputLutSettings_008) * _3310;
        float _3316 = _3313 + _3122;
        float _3317 = _3314 + _3123;
        float _3318 = _3315 + _3124;
        _3320 = _3316;
        _3321 = _3317;
        _3322 = _3318;
      } else {
        _3320 = _3122;
        _3321 = _3123;
        _3322 = _3124;
      }
      bool _3325 = ((uint)COM_256 > (uint)7);
      if (_3325) {
        bool _3329 = ((COM_128[7].InputLutSettings_000) > 0.0f);
        if (_3329) {
          int _3333 = (COM_128[7].InputLutSettings_012) & 15;
          int _3334 = (uint)((int)(COM_128[7].InputLutSettings_012)) >> 4;
          int _3335 = _3334 & 15;
          bool _3336 = ((uint)_3333 < (uint)2);
          if (_3336) {
            float _3338 = max(_1938, _1939);
            float _3339 = max(_3338, _1940);
            float _3340 = max(_3339, 9.999999974752427e-07f);
            float _3341 = _3340 * 1.9047620296478271f;
            float _3342 = 5.809524059295654f - _3341;
            float _3343 = _3342 * _3340;
            float _3344 = _3343 + -0.42976200580596924f;
            float _3345 = _3344 * 0.25f;
            float _3346 = 1.0f - _3340;
            float _3347 = abs(_3346);
            bool _3348 = (_3347 < 0.5249999761581421f);
            float _3349 = saturate(_3340);
            float _3350 = select(_3348, _3345, _3349);
            float _3351 = _3350 / _3340;
            float _3352 = _3351 * _1938;
            float _3353 = _3351 * _1939;
            float _3354 = _3351 * _1940;
            _3356 = _3351;
            _3357 = _3352;
            _3358 = _3353;
            _3359 = _3354;
          } else {
            _3356 = 1.0f;
            _3357 = _1938;
            _3358 = _1939;
            _3359 = _1940;
          }
          bool _3360 = (_3333 == 0);
          if (!_3360) {
            bool _3362 = (_3333 == 1);
            if (!_3362) {
              bool _3364 = (_3333 == 2);
              if (_3364) {
                bool _3366 = (_3357 > 0.010591000318527222f);
                bool _3367 = (_3358 > 0.010591000318527222f);
                bool _3368 = (_3359 > 0.010591000318527222f);
                float _3369 = _3357 * 5.555555820465088f;
                float _3370 = _3358 * 5.555555820465088f;
                float _3371 = _3359 * 5.555555820465088f;
                float _3372 = _3369 + 0.052271999418735504f;
                float _3373 = _3370 + 0.052271999418735504f;
                float _3374 = _3371 + 0.052271999418735504f;
                float _3375 = log2(_3372);
                float _3376 = log2(_3373);
                float _3377 = log2(_3374);
                float _3378 = _3375 * 0.07441160827875137f;
                float _3379 = _3376 * 0.07441160827875137f;
                float _3380 = _3377 * 0.07441160827875137f;
                float _3381 = _3378 + 0.3855369985103607f;
                float _3382 = _3379 + 0.3855369985103607f;
                float _3383 = _3380 + 0.3855369985103607f;
                float _3384 = _3357 * 5.367654800415039f;
                float _3385 = _3358 * 5.367654800415039f;
                float _3386 = _3359 * 5.367654800415039f;
                float _3387 = _3384 + 0.09280899912118912f;
                float _3388 = _3385 + 0.09280899912118912f;
                float _3389 = _3386 + 0.09280899912118912f;
                float _3390 = select(_3366, _3381, _3387);
                float _3391 = select(_3367, _3382, _3388);
                float _3392 = select(_3368, _3383, _3389);
                _3422 = _3390;
                _3423 = _3391;
                _3424 = _3392;
              } else {
                _3422 = _3357;
                _3423 = _3358;
                _3424 = _3359;
              }
            } else {
              bool _3394 = (_3357 <= 0.0031308000907301903f);
              bool _3395 = (_3358 <= 0.0031308000907301903f);
              bool _3396 = (_3359 <= 0.0031308000907301903f);
              float _3397 = _3357 * 12.920000076293945f;
              float _3398 = _3358 * 12.920000076293945f;
              float _3399 = _3359 * 12.920000076293945f;
              float _3400 = abs(_3357);
              float _3401 = abs(_3358);
              float _3402 = abs(_3359);
              float _3403 = log2(_3400);
              float _3404 = log2(_3401);
              float _3405 = log2(_3402);
              float _3406 = _3403 * 0.4166666567325592f;
              float _3407 = _3404 * 0.4166666567325592f;
              float _3408 = _3405 * 0.4166666567325592f;
              float _3409 = exp2(_3406);
              float _3410 = exp2(_3407);
              float _3411 = exp2(_3408);
              float _3412 = _3409 * 1.0549999475479126f;
              float _3413 = _3410 * 1.0549999475479126f;
              float _3414 = _3411 * 1.0549999475479126f;
              float _3415 = _3412 + -0.054999999701976776f;
              float _3416 = _3413 + -0.054999999701976776f;
              float _3417 = _3414 + -0.054999999701976776f;
              float _3418 = select(_3394, _3397, _3415);
              float _3419 = select(_3395, _3398, _3416);
              float _3420 = select(_3396, _3399, _3417);
              _3422 = _3418;
              _3423 = _3419;
              _3424 = _3420;
            }
          } else {
            _3422 = _3357;
            _3423 = _3358;
            _3424 = _3359;
          }
          float _3425 = (COM_128[7].InputLutSettings_000) * _3422;
          float _3426 = (COM_128[7].InputLutSettings_000) * _3423;
          float _3427 = (COM_128[7].InputLutSettings_000) * _3424;
          float _3429 = _3425 + (COM_128[7].InputLutSettings_004);
          float _3430 = _3426 + (COM_128[7].InputLutSettings_004);
          float _3431 = _3427 + (COM_128[7].InputLutSettings_004);
          float4 _3433 = t0[7u].SampleLevel(s0, float3(_3429, _3430, _3431), 0.0f);
          bool _3437 = (_3335 == 0);
          if (!_3437) {
            bool _3439 = (_3335 == 1);
            if (!_3439) {
              bool _3441 = (_3335 == 2);
              if (_3441) {
                bool _3443 = (_3433.x > 0.1496579945087433f);
                bool _3444 = (_3433.y > 0.1496579945087433f);
                bool _3445 = (_3433.z > 0.1496579945087433f);
                float _3446 = _3433.x + -0.3855369985103607f;
                float _3447 = _3433.y + -0.3855369985103607f;
                float _3448 = _3433.z + -0.3855369985103607f;
                float _3449 = _3446 * 13.438764572143555f;
                float _3450 = _3447 * 13.438764572143555f;
                float _3451 = _3448 * 13.438764572143555f;
                float _3452 = exp2(_3449);
                float _3453 = exp2(_3450);
                float _3454 = exp2(_3451);
                float _3455 = _3452 + -2.0f;
                float _3456 = _3453 + -2.0f;
                float _3457 = _3454 + -2.0f;
                float _3458 = _3455 * 0.17999999225139618f;
                float _3459 = _3456 * 0.17999999225139618f;
                float _3460 = _3457 * 0.17999999225139618f;
                float _3461 = _3433.x + -0.09280899912118912f;
                float _3462 = _3433.y + -0.09280899912118912f;
                float _3463 = _3433.z + -0.09280899912118912f;
                float _3464 = _3461 * 0.1863010972738266f;
                float _3465 = _3462 * 0.1863010972738266f;
                float _3466 = _3463 * 0.1863010972738266f;
                float _3467 = select(_3443, _3458, _3464);
                float _3468 = select(_3444, _3459, _3465);
                float _3469 = select(_3445, _3460, _3466);
                _3499 = _3467;
                _3500 = _3468;
                _3501 = _3469;
              } else {
                _3499 = _3433.x;
                _3500 = _3433.y;
                _3501 = _3433.z;
              }
            } else {
              bool _3471 = (_3433.x <= 0.040449999272823334f);
              bool _3472 = (_3433.y <= 0.040449999272823334f);
              bool _3473 = (_3433.z <= 0.040449999272823334f);
              float _3474 = _3433.x * 0.07739938050508499f;
              float _3475 = _3433.y * 0.07739938050508499f;
              float _3476 = _3433.z * 0.07739938050508499f;
              float _3477 = _3433.x + 0.054999999701976776f;
              float _3478 = _3433.y + 0.054999999701976776f;
              float _3479 = _3433.z + 0.054999999701976776f;
              float _3480 = _3477 * 0.9478673338890076f;
              float _3481 = _3478 * 0.9478673338890076f;
              float _3482 = _3479 * 0.9478673338890076f;
              float _3483 = abs(_3480);
              float _3484 = abs(_3481);
              float _3485 = abs(_3482);
              float _3486 = log2(_3483);
              float _3487 = log2(_3484);
              float _3488 = log2(_3485);
              float _3489 = _3486 * 2.4000000953674316f;
              float _3490 = _3487 * 2.4000000953674316f;
              float _3491 = _3488 * 2.4000000953674316f;
              float _3492 = exp2(_3489);
              float _3493 = exp2(_3490);
              float _3494 = exp2(_3491);
              float _3495 = select(_3471, _3474, _3492);
              float _3496 = select(_3472, _3475, _3493);
              float _3497 = select(_3473, _3476, _3494);
              _3499 = _3495;
              _3500 = _3496;
              _3501 = _3497;
            }
          } else {
            _3499 = _3433.x;
            _3500 = _3433.y;
            _3501 = _3433.z;
          }
          float _3502 = _3499 / _3356;
          float _3503 = _3500 / _3356;
          float _3504 = _3501 / _3356;
          _3506 = _3502;
          _3507 = _3503;
          _3508 = _3504;
        } else {
          _3506 = _1938;
          _3507 = _1939;
          _3508 = _1940;
        }
        float _3511 = (COM_128[7].InputLutSettings_008) * _3506;
        float _3512 = (COM_128[7].InputLutSettings_008) * _3507;
        float _3513 = (COM_128[7].InputLutSettings_008) * _3508;
        float _3514 = _3511 + _3320;
        float _3515 = _3512 + _3321;
        float _3516 = _3513 + _3322;
        _3518 = _3514;
        _3519 = _3515;
        _3520 = _3516;
      } else {
        _3518 = _3320;
        _3519 = _3321;
        _3520 = _3322;
      }
    } else {
      _3518 = _1938;
      _3519 = _1939;
      _3520 = _1940;
    }
  } else {
    _3518 = _1938;
    _3519 = _1939;
    _3520 = _1940;
  }
  bool _3523 = (COM_276 == 0);
  bool _3525 = (COM_284 == 1);
  bool _3526 = _3523 && _3525;
  if (_3526) {
    float _3528 = _3518 * 0.6274020075798035f;
    float _3529 = mad(0.3292919993400574f, _3519, _3528);
    float _3530 = mad(0.04330600053071976f, _3520, _3529);
    float _3531 = _3518 * 0.06909500062465668f;
    float _3532 = mad(0.919543981552124f, _3519, _3531);
    float _3533 = mad(0.011359999887645245f, _3520, _3532);
    float _3534 = _3518 * 0.016394000500440598f;
    float _3535 = mad(0.08802799880504608f, _3519, _3534);
    float _3536 = mad(0.8955780267715454f, _3520, _3535);
    _3538 = _3530;
    _3539 = _3533;
    _3540 = _3536;
  } else {
    _3538 = _3518;
    _3539 = _3519;
    _3540 = _3520;
  }
  int _3541 = asint(_3538);
  int _3542 = asint(_3539);
  int _3543 = asint(_3540);
  uint _3544 = _3541 + 65536u;
  uint _3545 = _3542 + 65536u;
  uint _3546 = _3543 + 131072u;
  float _3547 = asfloat(_3544);
  float _3548 = asfloat(_3545);
  float _3549 = asfloat(_3546);
  u0[int3((uint)(SV_DispatchThreadID.x), (uint)(SV_DispatchThreadID.y), (uint)(SV_DispatchThreadID.z))] = float4(_3547, _3548, _3549, 0.0f);
}
