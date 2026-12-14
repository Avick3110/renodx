// Cyberpunk 2077 2.5: LUT builder none lowbit, vanilla 1:1 baseline (no RenoDX changes).
// 0x4C334EFF cs_6_0, decompiled from the game bytecode with RenoDX decomp.exe;
// original bytecode and raw decompiler output live outside src/ in tmp/cp2077/original/ (0x4C334EFF.cs.cso, 0x4C334EFF.cs_6_0.hlsl).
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
  float _1897;
  float _1898;
  float _1899;
  float _1900;
  float _1963;
  float _1964;
  float _1965;
  float _2040;
  float _2041;
  float _2042;
  float _2047;
  float _2048;
  float _2049;
  float _2088;
  float _2089;
  float _2090;
  float _2091;
  float _2154;
  float _2155;
  float _2156;
  float _2231;
  float _2232;
  float _2233;
  float _2238;
  float _2239;
  float _2240;
  float _2250;
  float _2251;
  float _2252;
  float _2286;
  float _2287;
  float _2288;
  float _2289;
  float _2352;
  float _2353;
  float _2354;
  float _2429;
  float _2430;
  float _2431;
  float _2436;
  float _2437;
  float _2438;
  float _2448;
  float _2449;
  float _2450;
  float _2484;
  float _2485;
  float _2486;
  float _2487;
  float _2550;
  float _2551;
  float _2552;
  float _2627;
  float _2628;
  float _2629;
  float _2634;
  float _2635;
  float _2636;
  float _2646;
  float _2647;
  float _2648;
  float _2682;
  float _2683;
  float _2684;
  float _2685;
  float _2748;
  float _2749;
  float _2750;
  float _2825;
  float _2826;
  float _2827;
  float _2832;
  float _2833;
  float _2834;
  float _2844;
  float _2845;
  float _2846;
  float _2880;
  float _2881;
  float _2882;
  float _2883;
  float _2946;
  float _2947;
  float _2948;
  float _3023;
  float _3024;
  float _3025;
  float _3030;
  float _3031;
  float _3032;
  float _3042;
  float _3043;
  float _3044;
  float _3078;
  float _3079;
  float _3080;
  float _3081;
  float _3144;
  float _3145;
  float _3146;
  float _3221;
  float _3222;
  float _3223;
  float _3228;
  float _3229;
  float _3230;
  float _3240;
  float _3241;
  float _3242;
  float _3276;
  float _3277;
  float _3278;
  float _3279;
  float _3342;
  float _3343;
  float _3344;
  float _3419;
  float _3420;
  float _3421;
  float _3426;
  float _3427;
  float _3428;
  float _3438;
  float _3439;
  float _3440;
  float _3458;
  float _3459;
  float _3460;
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
  float _1857 = _1852 * COM_288;
  float _1858 = _1853 * COM_288;
  float _1859 = _1854 * COM_288;
  bool _1862 = (COM_276 == 0);
  if (_1862) {
    bool _1866 = (COM_256 == 0);
    if (!_1866) {
      bool _1870 = ((COM_128[0].InputLutSettings_000) > 0.0f);
      if (_1870) {
        int _1874 = (COM_128[0].InputLutSettings_012) & 15;
        int _1875 = (uint)((int)(COM_128[0].InputLutSettings_012)) >> 4;
        int _1876 = _1875 & 15;
        bool _1877 = ((uint)_1874 < (uint)2);
        if (_1877) {
          float _1879 = max(_1857, _1858);
          float _1880 = max(_1879, _1859);
          float _1881 = max(_1880, 9.999999974752427e-07f);
          float _1882 = _1881 * 1.9047620296478271f;
          float _1883 = 5.809524059295654f - _1882;
          float _1884 = _1883 * _1881;
          float _1885 = _1884 + -0.42976200580596924f;
          float _1886 = _1885 * 0.25f;
          float _1887 = 1.0f - _1881;
          float _1888 = abs(_1887);
          bool _1889 = (_1888 < 0.5249999761581421f);
          float _1890 = saturate(_1881);
          float _1891 = select(_1889, _1886, _1890);
          float _1892 = _1891 / _1881;
          float _1893 = _1892 * _1857;
          float _1894 = _1892 * _1858;
          float _1895 = _1892 * _1859;
          _1897 = _1893;
          _1898 = _1894;
          _1899 = _1895;
          _1900 = _1892;
        } else {
          _1897 = _1857;
          _1898 = _1858;
          _1899 = _1859;
          _1900 = 1.0f;
        }
        bool _1901 = (_1874 == 0);
        if (!_1901) {
          bool _1903 = (_1874 == 1);
          if (!_1903) {
            bool _1905 = (_1874 == 2);
            if (_1905) {
              bool _1907 = (_1897 > 0.010591000318527222f);
              bool _1908 = (_1898 > 0.010591000318527222f);
              bool _1909 = (_1899 > 0.010591000318527222f);
              float _1910 = _1897 * 5.555555820465088f;
              float _1911 = _1898 * 5.555555820465088f;
              float _1912 = _1899 * 5.555555820465088f;
              float _1913 = _1910 + 0.052271999418735504f;
              float _1914 = _1911 + 0.052271999418735504f;
              float _1915 = _1912 + 0.052271999418735504f;
              float _1916 = log2(_1913);
              float _1917 = log2(_1914);
              float _1918 = log2(_1915);
              float _1919 = _1916 * 0.07441160827875137f;
              float _1920 = _1917 * 0.07441160827875137f;
              float _1921 = _1918 * 0.07441160827875137f;
              float _1922 = _1919 + 0.3855369985103607f;
              float _1923 = _1920 + 0.3855369985103607f;
              float _1924 = _1921 + 0.3855369985103607f;
              float _1925 = _1897 * 5.367654800415039f;
              float _1926 = _1898 * 5.367654800415039f;
              float _1927 = _1899 * 5.367654800415039f;
              float _1928 = _1925 + 0.09280899912118912f;
              float _1929 = _1926 + 0.09280899912118912f;
              float _1930 = _1927 + 0.09280899912118912f;
              float _1931 = select(_1907, _1922, _1928);
              float _1932 = select(_1908, _1923, _1929);
              float _1933 = select(_1909, _1924, _1930);
              _1963 = _1931;
              _1964 = _1932;
              _1965 = _1933;
            } else {
              _1963 = _1897;
              _1964 = _1898;
              _1965 = _1899;
            }
          } else {
            bool _1935 = (_1897 <= 0.0031308000907301903f);
            bool _1936 = (_1898 <= 0.0031308000907301903f);
            bool _1937 = (_1899 <= 0.0031308000907301903f);
            float _1938 = _1897 * 12.920000076293945f;
            float _1939 = _1898 * 12.920000076293945f;
            float _1940 = _1899 * 12.920000076293945f;
            float _1941 = abs(_1897);
            float _1942 = abs(_1898);
            float _1943 = abs(_1899);
            float _1944 = log2(_1941);
            float _1945 = log2(_1942);
            float _1946 = log2(_1943);
            float _1947 = _1944 * 0.4166666567325592f;
            float _1948 = _1945 * 0.4166666567325592f;
            float _1949 = _1946 * 0.4166666567325592f;
            float _1950 = exp2(_1947);
            float _1951 = exp2(_1948);
            float _1952 = exp2(_1949);
            float _1953 = _1950 * 1.0549999475479126f;
            float _1954 = _1951 * 1.0549999475479126f;
            float _1955 = _1952 * 1.0549999475479126f;
            float _1956 = _1953 + -0.054999999701976776f;
            float _1957 = _1954 + -0.054999999701976776f;
            float _1958 = _1955 + -0.054999999701976776f;
            float _1959 = select(_1935, _1938, _1956);
            float _1960 = select(_1936, _1939, _1957);
            float _1961 = select(_1937, _1940, _1958);
            _1963 = _1959;
            _1964 = _1960;
            _1965 = _1961;
          }
        } else {
          _1963 = _1897;
          _1964 = _1898;
          _1965 = _1899;
        }
        float _1966 = (COM_128[0].InputLutSettings_000) * _1963;
        float _1967 = (COM_128[0].InputLutSettings_000) * _1964;
        float _1968 = (COM_128[0].InputLutSettings_000) * _1965;
        float _1970 = _1966 + (COM_128[0].InputLutSettings_004);
        float _1971 = _1967 + (COM_128[0].InputLutSettings_004);
        float _1972 = _1968 + (COM_128[0].InputLutSettings_004);
        float4 _1974 = t0[0u].SampleLevel(s0, float3(_1970, _1971, _1972), 0.0f);
        bool _1978 = (_1876 == 0);
        if (!_1978) {
          bool _1980 = (_1876 == 1);
          if (!_1980) {
            bool _1982 = (_1876 == 2);
            if (_1982) {
              bool _1984 = (_1974.x > 0.1496579945087433f);
              bool _1985 = (_1974.y > 0.1496579945087433f);
              bool _1986 = (_1974.z > 0.1496579945087433f);
              float _1987 = _1974.x + -0.3855369985103607f;
              float _1988 = _1974.y + -0.3855369985103607f;
              float _1989 = _1974.z + -0.3855369985103607f;
              float _1990 = _1987 * 13.438764572143555f;
              float _1991 = _1988 * 13.438764572143555f;
              float _1992 = _1989 * 13.438764572143555f;
              float _1993 = exp2(_1990);
              float _1994 = exp2(_1991);
              float _1995 = exp2(_1992);
              float _1996 = _1993 + -2.0f;
              float _1997 = _1994 + -2.0f;
              float _1998 = _1995 + -2.0f;
              float _1999 = _1996 * 0.17999999225139618f;
              float _2000 = _1997 * 0.17999999225139618f;
              float _2001 = _1998 * 0.17999999225139618f;
              float _2002 = _1974.x + -0.09280899912118912f;
              float _2003 = _1974.y + -0.09280899912118912f;
              float _2004 = _1974.z + -0.09280899912118912f;
              float _2005 = _2002 * 0.1863010972738266f;
              float _2006 = _2003 * 0.1863010972738266f;
              float _2007 = _2004 * 0.1863010972738266f;
              float _2008 = select(_1984, _1999, _2005);
              float _2009 = select(_1985, _2000, _2006);
              float _2010 = select(_1986, _2001, _2007);
              _2040 = _2008;
              _2041 = _2009;
              _2042 = _2010;
            } else {
              _2040 = _1974.x;
              _2041 = _1974.y;
              _2042 = _1974.z;
            }
          } else {
            bool _2012 = (_1974.x <= 0.040449999272823334f);
            bool _2013 = (_1974.y <= 0.040449999272823334f);
            bool _2014 = (_1974.z <= 0.040449999272823334f);
            float _2015 = _1974.x * 0.07739938050508499f;
            float _2016 = _1974.y * 0.07739938050508499f;
            float _2017 = _1974.z * 0.07739938050508499f;
            float _2018 = _1974.x + 0.054999999701976776f;
            float _2019 = _1974.y + 0.054999999701976776f;
            float _2020 = _1974.z + 0.054999999701976776f;
            float _2021 = _2018 * 0.9478673338890076f;
            float _2022 = _2019 * 0.9478673338890076f;
            float _2023 = _2020 * 0.9478673338890076f;
            float _2024 = abs(_2021);
            float _2025 = abs(_2022);
            float _2026 = abs(_2023);
            float _2027 = log2(_2024);
            float _2028 = log2(_2025);
            float _2029 = log2(_2026);
            float _2030 = _2027 * 2.4000000953674316f;
            float _2031 = _2028 * 2.4000000953674316f;
            float _2032 = _2029 * 2.4000000953674316f;
            float _2033 = exp2(_2030);
            float _2034 = exp2(_2031);
            float _2035 = exp2(_2032);
            float _2036 = select(_2012, _2015, _2033);
            float _2037 = select(_2013, _2016, _2034);
            float _2038 = select(_2014, _2017, _2035);
            _2040 = _2036;
            _2041 = _2037;
            _2042 = _2038;
          }
        } else {
          _2040 = _1974.x;
          _2041 = _1974.y;
          _2042 = _1974.z;
        }
        float _2043 = _2040 / _1900;
        float _2044 = _2041 / _1900;
        float _2045 = _2042 / _1900;
        _2047 = _2043;
        _2048 = _2044;
        _2049 = _2045;
      } else {
        _2047 = _1857;
        _2048 = _1858;
        _2049 = _1859;
      }
      float _2052 = (COM_128[0].InputLutSettings_008) * _2047;
      float _2053 = (COM_128[0].InputLutSettings_008) * _2048;
      float _2054 = (COM_128[0].InputLutSettings_008) * _2049;
      bool _2057 = ((uint)COM_256 > (uint)1);
      if (_2057) {
        bool _2061 = ((COM_128[1].InputLutSettings_000) > 0.0f);
        if (_2061) {
          int _2065 = (COM_128[1].InputLutSettings_012) & 15;
          int _2066 = (uint)((int)(COM_128[1].InputLutSettings_012)) >> 4;
          int _2067 = _2066 & 15;
          bool _2068 = ((uint)_2065 < (uint)2);
          if (_2068) {
            float _2070 = max(_1857, _1858);
            float _2071 = max(_2070, _1859);
            float _2072 = max(_2071, 9.999999974752427e-07f);
            float _2073 = _2072 * 1.9047620296478271f;
            float _2074 = 5.809524059295654f - _2073;
            float _2075 = _2074 * _2072;
            float _2076 = _2075 + -0.42976200580596924f;
            float _2077 = _2076 * 0.25f;
            float _2078 = 1.0f - _2072;
            float _2079 = abs(_2078);
            bool _2080 = (_2079 < 0.5249999761581421f);
            float _2081 = saturate(_2072);
            float _2082 = select(_2080, _2077, _2081);
            float _2083 = _2082 / _2072;
            float _2084 = _2083 * _1857;
            float _2085 = _2083 * _1858;
            float _2086 = _2083 * _1859;
            _2088 = _2084;
            _2089 = _2085;
            _2090 = _2086;
            _2091 = _2083;
          } else {
            _2088 = _1857;
            _2089 = _1858;
            _2090 = _1859;
            _2091 = 1.0f;
          }
          bool _2092 = (_2065 == 0);
          if (!_2092) {
            bool _2094 = (_2065 == 1);
            if (!_2094) {
              bool _2096 = (_2065 == 2);
              if (_2096) {
                bool _2098 = (_2088 > 0.010591000318527222f);
                bool _2099 = (_2089 > 0.010591000318527222f);
                bool _2100 = (_2090 > 0.010591000318527222f);
                float _2101 = _2088 * 5.555555820465088f;
                float _2102 = _2089 * 5.555555820465088f;
                float _2103 = _2090 * 5.555555820465088f;
                float _2104 = _2101 + 0.052271999418735504f;
                float _2105 = _2102 + 0.052271999418735504f;
                float _2106 = _2103 + 0.052271999418735504f;
                float _2107 = log2(_2104);
                float _2108 = log2(_2105);
                float _2109 = log2(_2106);
                float _2110 = _2107 * 0.07441160827875137f;
                float _2111 = _2108 * 0.07441160827875137f;
                float _2112 = _2109 * 0.07441160827875137f;
                float _2113 = _2110 + 0.3855369985103607f;
                float _2114 = _2111 + 0.3855369985103607f;
                float _2115 = _2112 + 0.3855369985103607f;
                float _2116 = _2088 * 5.367654800415039f;
                float _2117 = _2089 * 5.367654800415039f;
                float _2118 = _2090 * 5.367654800415039f;
                float _2119 = _2116 + 0.09280899912118912f;
                float _2120 = _2117 + 0.09280899912118912f;
                float _2121 = _2118 + 0.09280899912118912f;
                float _2122 = select(_2098, _2113, _2119);
                float _2123 = select(_2099, _2114, _2120);
                float _2124 = select(_2100, _2115, _2121);
                _2154 = _2122;
                _2155 = _2123;
                _2156 = _2124;
              } else {
                _2154 = _2088;
                _2155 = _2089;
                _2156 = _2090;
              }
            } else {
              bool _2126 = (_2088 <= 0.0031308000907301903f);
              bool _2127 = (_2089 <= 0.0031308000907301903f);
              bool _2128 = (_2090 <= 0.0031308000907301903f);
              float _2129 = _2088 * 12.920000076293945f;
              float _2130 = _2089 * 12.920000076293945f;
              float _2131 = _2090 * 12.920000076293945f;
              float _2132 = abs(_2088);
              float _2133 = abs(_2089);
              float _2134 = abs(_2090);
              float _2135 = log2(_2132);
              float _2136 = log2(_2133);
              float _2137 = log2(_2134);
              float _2138 = _2135 * 0.4166666567325592f;
              float _2139 = _2136 * 0.4166666567325592f;
              float _2140 = _2137 * 0.4166666567325592f;
              float _2141 = exp2(_2138);
              float _2142 = exp2(_2139);
              float _2143 = exp2(_2140);
              float _2144 = _2141 * 1.0549999475479126f;
              float _2145 = _2142 * 1.0549999475479126f;
              float _2146 = _2143 * 1.0549999475479126f;
              float _2147 = _2144 + -0.054999999701976776f;
              float _2148 = _2145 + -0.054999999701976776f;
              float _2149 = _2146 + -0.054999999701976776f;
              float _2150 = select(_2126, _2129, _2147);
              float _2151 = select(_2127, _2130, _2148);
              float _2152 = select(_2128, _2131, _2149);
              _2154 = _2150;
              _2155 = _2151;
              _2156 = _2152;
            }
          } else {
            _2154 = _2088;
            _2155 = _2089;
            _2156 = _2090;
          }
          float _2157 = (COM_128[1].InputLutSettings_000) * _2154;
          float _2158 = (COM_128[1].InputLutSettings_000) * _2155;
          float _2159 = (COM_128[1].InputLutSettings_000) * _2156;
          float _2161 = _2157 + (COM_128[1].InputLutSettings_004);
          float _2162 = _2158 + (COM_128[1].InputLutSettings_004);
          float _2163 = _2159 + (COM_128[1].InputLutSettings_004);
          float4 _2165 = t0[1u].SampleLevel(s0, float3(_2161, _2162, _2163), 0.0f);
          bool _2169 = (_2067 == 0);
          if (!_2169) {
            bool _2171 = (_2067 == 1);
            if (!_2171) {
              bool _2173 = (_2067 == 2);
              if (_2173) {
                bool _2175 = (_2165.x > 0.1496579945087433f);
                bool _2176 = (_2165.y > 0.1496579945087433f);
                bool _2177 = (_2165.z > 0.1496579945087433f);
                float _2178 = _2165.x + -0.3855369985103607f;
                float _2179 = _2165.y + -0.3855369985103607f;
                float _2180 = _2165.z + -0.3855369985103607f;
                float _2181 = _2178 * 13.438764572143555f;
                float _2182 = _2179 * 13.438764572143555f;
                float _2183 = _2180 * 13.438764572143555f;
                float _2184 = exp2(_2181);
                float _2185 = exp2(_2182);
                float _2186 = exp2(_2183);
                float _2187 = _2184 + -2.0f;
                float _2188 = _2185 + -2.0f;
                float _2189 = _2186 + -2.0f;
                float _2190 = _2187 * 0.17999999225139618f;
                float _2191 = _2188 * 0.17999999225139618f;
                float _2192 = _2189 * 0.17999999225139618f;
                float _2193 = _2165.x + -0.09280899912118912f;
                float _2194 = _2165.y + -0.09280899912118912f;
                float _2195 = _2165.z + -0.09280899912118912f;
                float _2196 = _2193 * 0.1863010972738266f;
                float _2197 = _2194 * 0.1863010972738266f;
                float _2198 = _2195 * 0.1863010972738266f;
                float _2199 = select(_2175, _2190, _2196);
                float _2200 = select(_2176, _2191, _2197);
                float _2201 = select(_2177, _2192, _2198);
                _2231 = _2199;
                _2232 = _2200;
                _2233 = _2201;
              } else {
                _2231 = _2165.x;
                _2232 = _2165.y;
                _2233 = _2165.z;
              }
            } else {
              bool _2203 = (_2165.x <= 0.040449999272823334f);
              bool _2204 = (_2165.y <= 0.040449999272823334f);
              bool _2205 = (_2165.z <= 0.040449999272823334f);
              float _2206 = _2165.x * 0.07739938050508499f;
              float _2207 = _2165.y * 0.07739938050508499f;
              float _2208 = _2165.z * 0.07739938050508499f;
              float _2209 = _2165.x + 0.054999999701976776f;
              float _2210 = _2165.y + 0.054999999701976776f;
              float _2211 = _2165.z + 0.054999999701976776f;
              float _2212 = _2209 * 0.9478673338890076f;
              float _2213 = _2210 * 0.9478673338890076f;
              float _2214 = _2211 * 0.9478673338890076f;
              float _2215 = abs(_2212);
              float _2216 = abs(_2213);
              float _2217 = abs(_2214);
              float _2218 = log2(_2215);
              float _2219 = log2(_2216);
              float _2220 = log2(_2217);
              float _2221 = _2218 * 2.4000000953674316f;
              float _2222 = _2219 * 2.4000000953674316f;
              float _2223 = _2220 * 2.4000000953674316f;
              float _2224 = exp2(_2221);
              float _2225 = exp2(_2222);
              float _2226 = exp2(_2223);
              float _2227 = select(_2203, _2206, _2224);
              float _2228 = select(_2204, _2207, _2225);
              float _2229 = select(_2205, _2208, _2226);
              _2231 = _2227;
              _2232 = _2228;
              _2233 = _2229;
            }
          } else {
            _2231 = _2165.x;
            _2232 = _2165.y;
            _2233 = _2165.z;
          }
          float _2234 = _2231 / _2091;
          float _2235 = _2232 / _2091;
          float _2236 = _2233 / _2091;
          _2238 = _2234;
          _2239 = _2235;
          _2240 = _2236;
        } else {
          _2238 = _1857;
          _2239 = _1858;
          _2240 = _1859;
        }
        float _2243 = (COM_128[1].InputLutSettings_008) * _2238;
        float _2244 = (COM_128[1].InputLutSettings_008) * _2239;
        float _2245 = (COM_128[1].InputLutSettings_008) * _2240;
        float _2246 = _2243 + _2052;
        float _2247 = _2244 + _2053;
        float _2248 = _2245 + _2054;
        _2250 = _2246;
        _2251 = _2247;
        _2252 = _2248;
      } else {
        _2250 = _2052;
        _2251 = _2053;
        _2252 = _2054;
      }
      bool _2255 = ((uint)COM_256 > (uint)2);
      if (_2255) {
        bool _2259 = ((COM_128[2].InputLutSettings_000) > 0.0f);
        if (_2259) {
          int _2263 = (COM_128[2].InputLutSettings_012) & 15;
          int _2264 = (uint)((int)(COM_128[2].InputLutSettings_012)) >> 4;
          int _2265 = _2264 & 15;
          bool _2266 = ((uint)_2263 < (uint)2);
          if (_2266) {
            float _2268 = max(_1857, _1858);
            float _2269 = max(_2268, _1859);
            float _2270 = max(_2269, 9.999999974752427e-07f);
            float _2271 = _2270 * 1.9047620296478271f;
            float _2272 = 5.809524059295654f - _2271;
            float _2273 = _2272 * _2270;
            float _2274 = _2273 + -0.42976200580596924f;
            float _2275 = _2274 * 0.25f;
            float _2276 = 1.0f - _2270;
            float _2277 = abs(_2276);
            bool _2278 = (_2277 < 0.5249999761581421f);
            float _2279 = saturate(_2270);
            float _2280 = select(_2278, _2275, _2279);
            float _2281 = _2280 / _2270;
            float _2282 = _2281 * _1857;
            float _2283 = _2281 * _1858;
            float _2284 = _2281 * _1859;
            _2286 = _2282;
            _2287 = _2283;
            _2288 = _2284;
            _2289 = _2281;
          } else {
            _2286 = _1857;
            _2287 = _1858;
            _2288 = _1859;
            _2289 = 1.0f;
          }
          bool _2290 = (_2263 == 0);
          if (!_2290) {
            bool _2292 = (_2263 == 1);
            if (!_2292) {
              bool _2294 = (_2263 == 2);
              if (_2294) {
                bool _2296 = (_2286 > 0.010591000318527222f);
                bool _2297 = (_2287 > 0.010591000318527222f);
                bool _2298 = (_2288 > 0.010591000318527222f);
                float _2299 = _2286 * 5.555555820465088f;
                float _2300 = _2287 * 5.555555820465088f;
                float _2301 = _2288 * 5.555555820465088f;
                float _2302 = _2299 + 0.052271999418735504f;
                float _2303 = _2300 + 0.052271999418735504f;
                float _2304 = _2301 + 0.052271999418735504f;
                float _2305 = log2(_2302);
                float _2306 = log2(_2303);
                float _2307 = log2(_2304);
                float _2308 = _2305 * 0.07441160827875137f;
                float _2309 = _2306 * 0.07441160827875137f;
                float _2310 = _2307 * 0.07441160827875137f;
                float _2311 = _2308 + 0.3855369985103607f;
                float _2312 = _2309 + 0.3855369985103607f;
                float _2313 = _2310 + 0.3855369985103607f;
                float _2314 = _2286 * 5.367654800415039f;
                float _2315 = _2287 * 5.367654800415039f;
                float _2316 = _2288 * 5.367654800415039f;
                float _2317 = _2314 + 0.09280899912118912f;
                float _2318 = _2315 + 0.09280899912118912f;
                float _2319 = _2316 + 0.09280899912118912f;
                float _2320 = select(_2296, _2311, _2317);
                float _2321 = select(_2297, _2312, _2318);
                float _2322 = select(_2298, _2313, _2319);
                _2352 = _2320;
                _2353 = _2321;
                _2354 = _2322;
              } else {
                _2352 = _2286;
                _2353 = _2287;
                _2354 = _2288;
              }
            } else {
              bool _2324 = (_2286 <= 0.0031308000907301903f);
              bool _2325 = (_2287 <= 0.0031308000907301903f);
              bool _2326 = (_2288 <= 0.0031308000907301903f);
              float _2327 = _2286 * 12.920000076293945f;
              float _2328 = _2287 * 12.920000076293945f;
              float _2329 = _2288 * 12.920000076293945f;
              float _2330 = abs(_2286);
              float _2331 = abs(_2287);
              float _2332 = abs(_2288);
              float _2333 = log2(_2330);
              float _2334 = log2(_2331);
              float _2335 = log2(_2332);
              float _2336 = _2333 * 0.4166666567325592f;
              float _2337 = _2334 * 0.4166666567325592f;
              float _2338 = _2335 * 0.4166666567325592f;
              float _2339 = exp2(_2336);
              float _2340 = exp2(_2337);
              float _2341 = exp2(_2338);
              float _2342 = _2339 * 1.0549999475479126f;
              float _2343 = _2340 * 1.0549999475479126f;
              float _2344 = _2341 * 1.0549999475479126f;
              float _2345 = _2342 + -0.054999999701976776f;
              float _2346 = _2343 + -0.054999999701976776f;
              float _2347 = _2344 + -0.054999999701976776f;
              float _2348 = select(_2324, _2327, _2345);
              float _2349 = select(_2325, _2328, _2346);
              float _2350 = select(_2326, _2329, _2347);
              _2352 = _2348;
              _2353 = _2349;
              _2354 = _2350;
            }
          } else {
            _2352 = _2286;
            _2353 = _2287;
            _2354 = _2288;
          }
          float _2355 = (COM_128[2].InputLutSettings_000) * _2352;
          float _2356 = (COM_128[2].InputLutSettings_000) * _2353;
          float _2357 = (COM_128[2].InputLutSettings_000) * _2354;
          float _2359 = _2355 + (COM_128[2].InputLutSettings_004);
          float _2360 = _2356 + (COM_128[2].InputLutSettings_004);
          float _2361 = _2357 + (COM_128[2].InputLutSettings_004);
          float4 _2363 = t0[2u].SampleLevel(s0, float3(_2359, _2360, _2361), 0.0f);
          bool _2367 = (_2265 == 0);
          if (!_2367) {
            bool _2369 = (_2265 == 1);
            if (!_2369) {
              bool _2371 = (_2265 == 2);
              if (_2371) {
                bool _2373 = (_2363.x > 0.1496579945087433f);
                bool _2374 = (_2363.y > 0.1496579945087433f);
                bool _2375 = (_2363.z > 0.1496579945087433f);
                float _2376 = _2363.x + -0.3855369985103607f;
                float _2377 = _2363.y + -0.3855369985103607f;
                float _2378 = _2363.z + -0.3855369985103607f;
                float _2379 = _2376 * 13.438764572143555f;
                float _2380 = _2377 * 13.438764572143555f;
                float _2381 = _2378 * 13.438764572143555f;
                float _2382 = exp2(_2379);
                float _2383 = exp2(_2380);
                float _2384 = exp2(_2381);
                float _2385 = _2382 + -2.0f;
                float _2386 = _2383 + -2.0f;
                float _2387 = _2384 + -2.0f;
                float _2388 = _2385 * 0.17999999225139618f;
                float _2389 = _2386 * 0.17999999225139618f;
                float _2390 = _2387 * 0.17999999225139618f;
                float _2391 = _2363.x + -0.09280899912118912f;
                float _2392 = _2363.y + -0.09280899912118912f;
                float _2393 = _2363.z + -0.09280899912118912f;
                float _2394 = _2391 * 0.1863010972738266f;
                float _2395 = _2392 * 0.1863010972738266f;
                float _2396 = _2393 * 0.1863010972738266f;
                float _2397 = select(_2373, _2388, _2394);
                float _2398 = select(_2374, _2389, _2395);
                float _2399 = select(_2375, _2390, _2396);
                _2429 = _2397;
                _2430 = _2398;
                _2431 = _2399;
              } else {
                _2429 = _2363.x;
                _2430 = _2363.y;
                _2431 = _2363.z;
              }
            } else {
              bool _2401 = (_2363.x <= 0.040449999272823334f);
              bool _2402 = (_2363.y <= 0.040449999272823334f);
              bool _2403 = (_2363.z <= 0.040449999272823334f);
              float _2404 = _2363.x * 0.07739938050508499f;
              float _2405 = _2363.y * 0.07739938050508499f;
              float _2406 = _2363.z * 0.07739938050508499f;
              float _2407 = _2363.x + 0.054999999701976776f;
              float _2408 = _2363.y + 0.054999999701976776f;
              float _2409 = _2363.z + 0.054999999701976776f;
              float _2410 = _2407 * 0.9478673338890076f;
              float _2411 = _2408 * 0.9478673338890076f;
              float _2412 = _2409 * 0.9478673338890076f;
              float _2413 = abs(_2410);
              float _2414 = abs(_2411);
              float _2415 = abs(_2412);
              float _2416 = log2(_2413);
              float _2417 = log2(_2414);
              float _2418 = log2(_2415);
              float _2419 = _2416 * 2.4000000953674316f;
              float _2420 = _2417 * 2.4000000953674316f;
              float _2421 = _2418 * 2.4000000953674316f;
              float _2422 = exp2(_2419);
              float _2423 = exp2(_2420);
              float _2424 = exp2(_2421);
              float _2425 = select(_2401, _2404, _2422);
              float _2426 = select(_2402, _2405, _2423);
              float _2427 = select(_2403, _2406, _2424);
              _2429 = _2425;
              _2430 = _2426;
              _2431 = _2427;
            }
          } else {
            _2429 = _2363.x;
            _2430 = _2363.y;
            _2431 = _2363.z;
          }
          float _2432 = _2429 / _2289;
          float _2433 = _2430 / _2289;
          float _2434 = _2431 / _2289;
          _2436 = _2432;
          _2437 = _2433;
          _2438 = _2434;
        } else {
          _2436 = _1857;
          _2437 = _1858;
          _2438 = _1859;
        }
        float _2441 = (COM_128[2].InputLutSettings_008) * _2436;
        float _2442 = (COM_128[2].InputLutSettings_008) * _2437;
        float _2443 = (COM_128[2].InputLutSettings_008) * _2438;
        float _2444 = _2441 + _2250;
        float _2445 = _2442 + _2251;
        float _2446 = _2443 + _2252;
        _2448 = _2444;
        _2449 = _2445;
        _2450 = _2446;
      } else {
        _2448 = _2250;
        _2449 = _2251;
        _2450 = _2252;
      }
      bool _2453 = ((uint)COM_256 > (uint)3);
      if (_2453) {
        bool _2457 = ((COM_128[3].InputLutSettings_000) > 0.0f);
        if (_2457) {
          int _2461 = (COM_128[3].InputLutSettings_012) & 15;
          int _2462 = (uint)((int)(COM_128[3].InputLutSettings_012)) >> 4;
          int _2463 = _2462 & 15;
          bool _2464 = ((uint)_2461 < (uint)2);
          if (_2464) {
            float _2466 = max(_1857, _1858);
            float _2467 = max(_2466, _1859);
            float _2468 = max(_2467, 9.999999974752427e-07f);
            float _2469 = _2468 * 1.9047620296478271f;
            float _2470 = 5.809524059295654f - _2469;
            float _2471 = _2470 * _2468;
            float _2472 = _2471 + -0.42976200580596924f;
            float _2473 = _2472 * 0.25f;
            float _2474 = 1.0f - _2468;
            float _2475 = abs(_2474);
            bool _2476 = (_2475 < 0.5249999761581421f);
            float _2477 = saturate(_2468);
            float _2478 = select(_2476, _2473, _2477);
            float _2479 = _2478 / _2468;
            float _2480 = _2479 * _1857;
            float _2481 = _2479 * _1858;
            float _2482 = _2479 * _1859;
            _2484 = _2480;
            _2485 = _2481;
            _2486 = _2482;
            _2487 = _2479;
          } else {
            _2484 = _1857;
            _2485 = _1858;
            _2486 = _1859;
            _2487 = 1.0f;
          }
          bool _2488 = (_2461 == 0);
          if (!_2488) {
            bool _2490 = (_2461 == 1);
            if (!_2490) {
              bool _2492 = (_2461 == 2);
              if (_2492) {
                bool _2494 = (_2484 > 0.010591000318527222f);
                bool _2495 = (_2485 > 0.010591000318527222f);
                bool _2496 = (_2486 > 0.010591000318527222f);
                float _2497 = _2484 * 5.555555820465088f;
                float _2498 = _2485 * 5.555555820465088f;
                float _2499 = _2486 * 5.555555820465088f;
                float _2500 = _2497 + 0.052271999418735504f;
                float _2501 = _2498 + 0.052271999418735504f;
                float _2502 = _2499 + 0.052271999418735504f;
                float _2503 = log2(_2500);
                float _2504 = log2(_2501);
                float _2505 = log2(_2502);
                float _2506 = _2503 * 0.07441160827875137f;
                float _2507 = _2504 * 0.07441160827875137f;
                float _2508 = _2505 * 0.07441160827875137f;
                float _2509 = _2506 + 0.3855369985103607f;
                float _2510 = _2507 + 0.3855369985103607f;
                float _2511 = _2508 + 0.3855369985103607f;
                float _2512 = _2484 * 5.367654800415039f;
                float _2513 = _2485 * 5.367654800415039f;
                float _2514 = _2486 * 5.367654800415039f;
                float _2515 = _2512 + 0.09280899912118912f;
                float _2516 = _2513 + 0.09280899912118912f;
                float _2517 = _2514 + 0.09280899912118912f;
                float _2518 = select(_2494, _2509, _2515);
                float _2519 = select(_2495, _2510, _2516);
                float _2520 = select(_2496, _2511, _2517);
                _2550 = _2518;
                _2551 = _2519;
                _2552 = _2520;
              } else {
                _2550 = _2484;
                _2551 = _2485;
                _2552 = _2486;
              }
            } else {
              bool _2522 = (_2484 <= 0.0031308000907301903f);
              bool _2523 = (_2485 <= 0.0031308000907301903f);
              bool _2524 = (_2486 <= 0.0031308000907301903f);
              float _2525 = _2484 * 12.920000076293945f;
              float _2526 = _2485 * 12.920000076293945f;
              float _2527 = _2486 * 12.920000076293945f;
              float _2528 = abs(_2484);
              float _2529 = abs(_2485);
              float _2530 = abs(_2486);
              float _2531 = log2(_2528);
              float _2532 = log2(_2529);
              float _2533 = log2(_2530);
              float _2534 = _2531 * 0.4166666567325592f;
              float _2535 = _2532 * 0.4166666567325592f;
              float _2536 = _2533 * 0.4166666567325592f;
              float _2537 = exp2(_2534);
              float _2538 = exp2(_2535);
              float _2539 = exp2(_2536);
              float _2540 = _2537 * 1.0549999475479126f;
              float _2541 = _2538 * 1.0549999475479126f;
              float _2542 = _2539 * 1.0549999475479126f;
              float _2543 = _2540 + -0.054999999701976776f;
              float _2544 = _2541 + -0.054999999701976776f;
              float _2545 = _2542 + -0.054999999701976776f;
              float _2546 = select(_2522, _2525, _2543);
              float _2547 = select(_2523, _2526, _2544);
              float _2548 = select(_2524, _2527, _2545);
              _2550 = _2546;
              _2551 = _2547;
              _2552 = _2548;
            }
          } else {
            _2550 = _2484;
            _2551 = _2485;
            _2552 = _2486;
          }
          float _2553 = (COM_128[3].InputLutSettings_000) * _2550;
          float _2554 = (COM_128[3].InputLutSettings_000) * _2551;
          float _2555 = (COM_128[3].InputLutSettings_000) * _2552;
          float _2557 = _2553 + (COM_128[3].InputLutSettings_004);
          float _2558 = _2554 + (COM_128[3].InputLutSettings_004);
          float _2559 = _2555 + (COM_128[3].InputLutSettings_004);
          float4 _2561 = t0[3u].SampleLevel(s0, float3(_2557, _2558, _2559), 0.0f);
          bool _2565 = (_2463 == 0);
          if (!_2565) {
            bool _2567 = (_2463 == 1);
            if (!_2567) {
              bool _2569 = (_2463 == 2);
              if (_2569) {
                bool _2571 = (_2561.x > 0.1496579945087433f);
                bool _2572 = (_2561.y > 0.1496579945087433f);
                bool _2573 = (_2561.z > 0.1496579945087433f);
                float _2574 = _2561.x + -0.3855369985103607f;
                float _2575 = _2561.y + -0.3855369985103607f;
                float _2576 = _2561.z + -0.3855369985103607f;
                float _2577 = _2574 * 13.438764572143555f;
                float _2578 = _2575 * 13.438764572143555f;
                float _2579 = _2576 * 13.438764572143555f;
                float _2580 = exp2(_2577);
                float _2581 = exp2(_2578);
                float _2582 = exp2(_2579);
                float _2583 = _2580 + -2.0f;
                float _2584 = _2581 + -2.0f;
                float _2585 = _2582 + -2.0f;
                float _2586 = _2583 * 0.17999999225139618f;
                float _2587 = _2584 * 0.17999999225139618f;
                float _2588 = _2585 * 0.17999999225139618f;
                float _2589 = _2561.x + -0.09280899912118912f;
                float _2590 = _2561.y + -0.09280899912118912f;
                float _2591 = _2561.z + -0.09280899912118912f;
                float _2592 = _2589 * 0.1863010972738266f;
                float _2593 = _2590 * 0.1863010972738266f;
                float _2594 = _2591 * 0.1863010972738266f;
                float _2595 = select(_2571, _2586, _2592);
                float _2596 = select(_2572, _2587, _2593);
                float _2597 = select(_2573, _2588, _2594);
                _2627 = _2595;
                _2628 = _2596;
                _2629 = _2597;
              } else {
                _2627 = _2561.x;
                _2628 = _2561.y;
                _2629 = _2561.z;
              }
            } else {
              bool _2599 = (_2561.x <= 0.040449999272823334f);
              bool _2600 = (_2561.y <= 0.040449999272823334f);
              bool _2601 = (_2561.z <= 0.040449999272823334f);
              float _2602 = _2561.x * 0.07739938050508499f;
              float _2603 = _2561.y * 0.07739938050508499f;
              float _2604 = _2561.z * 0.07739938050508499f;
              float _2605 = _2561.x + 0.054999999701976776f;
              float _2606 = _2561.y + 0.054999999701976776f;
              float _2607 = _2561.z + 0.054999999701976776f;
              float _2608 = _2605 * 0.9478673338890076f;
              float _2609 = _2606 * 0.9478673338890076f;
              float _2610 = _2607 * 0.9478673338890076f;
              float _2611 = abs(_2608);
              float _2612 = abs(_2609);
              float _2613 = abs(_2610);
              float _2614 = log2(_2611);
              float _2615 = log2(_2612);
              float _2616 = log2(_2613);
              float _2617 = _2614 * 2.4000000953674316f;
              float _2618 = _2615 * 2.4000000953674316f;
              float _2619 = _2616 * 2.4000000953674316f;
              float _2620 = exp2(_2617);
              float _2621 = exp2(_2618);
              float _2622 = exp2(_2619);
              float _2623 = select(_2599, _2602, _2620);
              float _2624 = select(_2600, _2603, _2621);
              float _2625 = select(_2601, _2604, _2622);
              _2627 = _2623;
              _2628 = _2624;
              _2629 = _2625;
            }
          } else {
            _2627 = _2561.x;
            _2628 = _2561.y;
            _2629 = _2561.z;
          }
          float _2630 = _2627 / _2487;
          float _2631 = _2628 / _2487;
          float _2632 = _2629 / _2487;
          _2634 = _2630;
          _2635 = _2631;
          _2636 = _2632;
        } else {
          _2634 = _1857;
          _2635 = _1858;
          _2636 = _1859;
        }
        float _2639 = (COM_128[3].InputLutSettings_008) * _2634;
        float _2640 = (COM_128[3].InputLutSettings_008) * _2635;
        float _2641 = (COM_128[3].InputLutSettings_008) * _2636;
        float _2642 = _2639 + _2448;
        float _2643 = _2640 + _2449;
        float _2644 = _2641 + _2450;
        _2646 = _2642;
        _2647 = _2643;
        _2648 = _2644;
      } else {
        _2646 = _2448;
        _2647 = _2449;
        _2648 = _2450;
      }
      bool _2651 = ((uint)COM_256 > (uint)4);
      if (_2651) {
        bool _2655 = ((COM_128[4].InputLutSettings_000) > 0.0f);
        if (_2655) {
          int _2659 = (COM_128[4].InputLutSettings_012) & 15;
          int _2660 = (uint)((int)(COM_128[4].InputLutSettings_012)) >> 4;
          int _2661 = _2660 & 15;
          bool _2662 = ((uint)_2659 < (uint)2);
          if (_2662) {
            float _2664 = max(_1857, _1858);
            float _2665 = max(_2664, _1859);
            float _2666 = max(_2665, 9.999999974752427e-07f);
            float _2667 = _2666 * 1.9047620296478271f;
            float _2668 = 5.809524059295654f - _2667;
            float _2669 = _2668 * _2666;
            float _2670 = _2669 + -0.42976200580596924f;
            float _2671 = _2670 * 0.25f;
            float _2672 = 1.0f - _2666;
            float _2673 = abs(_2672);
            bool _2674 = (_2673 < 0.5249999761581421f);
            float _2675 = saturate(_2666);
            float _2676 = select(_2674, _2671, _2675);
            float _2677 = _2676 / _2666;
            float _2678 = _2677 * _1857;
            float _2679 = _2677 * _1858;
            float _2680 = _2677 * _1859;
            _2682 = _2678;
            _2683 = _2679;
            _2684 = _2680;
            _2685 = _2677;
          } else {
            _2682 = _1857;
            _2683 = _1858;
            _2684 = _1859;
            _2685 = 1.0f;
          }
          bool _2686 = (_2659 == 0);
          if (!_2686) {
            bool _2688 = (_2659 == 1);
            if (!_2688) {
              bool _2690 = (_2659 == 2);
              if (_2690) {
                bool _2692 = (_2682 > 0.010591000318527222f);
                bool _2693 = (_2683 > 0.010591000318527222f);
                bool _2694 = (_2684 > 0.010591000318527222f);
                float _2695 = _2682 * 5.555555820465088f;
                float _2696 = _2683 * 5.555555820465088f;
                float _2697 = _2684 * 5.555555820465088f;
                float _2698 = _2695 + 0.052271999418735504f;
                float _2699 = _2696 + 0.052271999418735504f;
                float _2700 = _2697 + 0.052271999418735504f;
                float _2701 = log2(_2698);
                float _2702 = log2(_2699);
                float _2703 = log2(_2700);
                float _2704 = _2701 * 0.07441160827875137f;
                float _2705 = _2702 * 0.07441160827875137f;
                float _2706 = _2703 * 0.07441160827875137f;
                float _2707 = _2704 + 0.3855369985103607f;
                float _2708 = _2705 + 0.3855369985103607f;
                float _2709 = _2706 + 0.3855369985103607f;
                float _2710 = _2682 * 5.367654800415039f;
                float _2711 = _2683 * 5.367654800415039f;
                float _2712 = _2684 * 5.367654800415039f;
                float _2713 = _2710 + 0.09280899912118912f;
                float _2714 = _2711 + 0.09280899912118912f;
                float _2715 = _2712 + 0.09280899912118912f;
                float _2716 = select(_2692, _2707, _2713);
                float _2717 = select(_2693, _2708, _2714);
                float _2718 = select(_2694, _2709, _2715);
                _2748 = _2716;
                _2749 = _2717;
                _2750 = _2718;
              } else {
                _2748 = _2682;
                _2749 = _2683;
                _2750 = _2684;
              }
            } else {
              bool _2720 = (_2682 <= 0.0031308000907301903f);
              bool _2721 = (_2683 <= 0.0031308000907301903f);
              bool _2722 = (_2684 <= 0.0031308000907301903f);
              float _2723 = _2682 * 12.920000076293945f;
              float _2724 = _2683 * 12.920000076293945f;
              float _2725 = _2684 * 12.920000076293945f;
              float _2726 = abs(_2682);
              float _2727 = abs(_2683);
              float _2728 = abs(_2684);
              float _2729 = log2(_2726);
              float _2730 = log2(_2727);
              float _2731 = log2(_2728);
              float _2732 = _2729 * 0.4166666567325592f;
              float _2733 = _2730 * 0.4166666567325592f;
              float _2734 = _2731 * 0.4166666567325592f;
              float _2735 = exp2(_2732);
              float _2736 = exp2(_2733);
              float _2737 = exp2(_2734);
              float _2738 = _2735 * 1.0549999475479126f;
              float _2739 = _2736 * 1.0549999475479126f;
              float _2740 = _2737 * 1.0549999475479126f;
              float _2741 = _2738 + -0.054999999701976776f;
              float _2742 = _2739 + -0.054999999701976776f;
              float _2743 = _2740 + -0.054999999701976776f;
              float _2744 = select(_2720, _2723, _2741);
              float _2745 = select(_2721, _2724, _2742);
              float _2746 = select(_2722, _2725, _2743);
              _2748 = _2744;
              _2749 = _2745;
              _2750 = _2746;
            }
          } else {
            _2748 = _2682;
            _2749 = _2683;
            _2750 = _2684;
          }
          float _2751 = (COM_128[4].InputLutSettings_000) * _2748;
          float _2752 = (COM_128[4].InputLutSettings_000) * _2749;
          float _2753 = (COM_128[4].InputLutSettings_000) * _2750;
          float _2755 = _2751 + (COM_128[4].InputLutSettings_004);
          float _2756 = _2752 + (COM_128[4].InputLutSettings_004);
          float _2757 = _2753 + (COM_128[4].InputLutSettings_004);
          float4 _2759 = t0[4u].SampleLevel(s0, float3(_2755, _2756, _2757), 0.0f);
          bool _2763 = (_2661 == 0);
          if (!_2763) {
            bool _2765 = (_2661 == 1);
            if (!_2765) {
              bool _2767 = (_2661 == 2);
              if (_2767) {
                bool _2769 = (_2759.x > 0.1496579945087433f);
                bool _2770 = (_2759.y > 0.1496579945087433f);
                bool _2771 = (_2759.z > 0.1496579945087433f);
                float _2772 = _2759.x + -0.3855369985103607f;
                float _2773 = _2759.y + -0.3855369985103607f;
                float _2774 = _2759.z + -0.3855369985103607f;
                float _2775 = _2772 * 13.438764572143555f;
                float _2776 = _2773 * 13.438764572143555f;
                float _2777 = _2774 * 13.438764572143555f;
                float _2778 = exp2(_2775);
                float _2779 = exp2(_2776);
                float _2780 = exp2(_2777);
                float _2781 = _2778 + -2.0f;
                float _2782 = _2779 + -2.0f;
                float _2783 = _2780 + -2.0f;
                float _2784 = _2781 * 0.17999999225139618f;
                float _2785 = _2782 * 0.17999999225139618f;
                float _2786 = _2783 * 0.17999999225139618f;
                float _2787 = _2759.x + -0.09280899912118912f;
                float _2788 = _2759.y + -0.09280899912118912f;
                float _2789 = _2759.z + -0.09280899912118912f;
                float _2790 = _2787 * 0.1863010972738266f;
                float _2791 = _2788 * 0.1863010972738266f;
                float _2792 = _2789 * 0.1863010972738266f;
                float _2793 = select(_2769, _2784, _2790);
                float _2794 = select(_2770, _2785, _2791);
                float _2795 = select(_2771, _2786, _2792);
                _2825 = _2793;
                _2826 = _2794;
                _2827 = _2795;
              } else {
                _2825 = _2759.x;
                _2826 = _2759.y;
                _2827 = _2759.z;
              }
            } else {
              bool _2797 = (_2759.x <= 0.040449999272823334f);
              bool _2798 = (_2759.y <= 0.040449999272823334f);
              bool _2799 = (_2759.z <= 0.040449999272823334f);
              float _2800 = _2759.x * 0.07739938050508499f;
              float _2801 = _2759.y * 0.07739938050508499f;
              float _2802 = _2759.z * 0.07739938050508499f;
              float _2803 = _2759.x + 0.054999999701976776f;
              float _2804 = _2759.y + 0.054999999701976776f;
              float _2805 = _2759.z + 0.054999999701976776f;
              float _2806 = _2803 * 0.9478673338890076f;
              float _2807 = _2804 * 0.9478673338890076f;
              float _2808 = _2805 * 0.9478673338890076f;
              float _2809 = abs(_2806);
              float _2810 = abs(_2807);
              float _2811 = abs(_2808);
              float _2812 = log2(_2809);
              float _2813 = log2(_2810);
              float _2814 = log2(_2811);
              float _2815 = _2812 * 2.4000000953674316f;
              float _2816 = _2813 * 2.4000000953674316f;
              float _2817 = _2814 * 2.4000000953674316f;
              float _2818 = exp2(_2815);
              float _2819 = exp2(_2816);
              float _2820 = exp2(_2817);
              float _2821 = select(_2797, _2800, _2818);
              float _2822 = select(_2798, _2801, _2819);
              float _2823 = select(_2799, _2802, _2820);
              _2825 = _2821;
              _2826 = _2822;
              _2827 = _2823;
            }
          } else {
            _2825 = _2759.x;
            _2826 = _2759.y;
            _2827 = _2759.z;
          }
          float _2828 = _2825 / _2685;
          float _2829 = _2826 / _2685;
          float _2830 = _2827 / _2685;
          _2832 = _2828;
          _2833 = _2829;
          _2834 = _2830;
        } else {
          _2832 = _1857;
          _2833 = _1858;
          _2834 = _1859;
        }
        float _2837 = (COM_128[4].InputLutSettings_008) * _2832;
        float _2838 = (COM_128[4].InputLutSettings_008) * _2833;
        float _2839 = (COM_128[4].InputLutSettings_008) * _2834;
        float _2840 = _2837 + _2646;
        float _2841 = _2838 + _2647;
        float _2842 = _2839 + _2648;
        _2844 = _2840;
        _2845 = _2841;
        _2846 = _2842;
      } else {
        _2844 = _2646;
        _2845 = _2647;
        _2846 = _2648;
      }
      bool _2849 = ((uint)COM_256 > (uint)5);
      if (_2849) {
        bool _2853 = ((COM_128[5].InputLutSettings_000) > 0.0f);
        if (_2853) {
          int _2857 = (COM_128[5].InputLutSettings_012) & 15;
          int _2858 = (uint)((int)(COM_128[5].InputLutSettings_012)) >> 4;
          int _2859 = _2858 & 15;
          bool _2860 = ((uint)_2857 < (uint)2);
          if (_2860) {
            float _2862 = max(_1857, _1858);
            float _2863 = max(_2862, _1859);
            float _2864 = max(_2863, 9.999999974752427e-07f);
            float _2865 = _2864 * 1.9047620296478271f;
            float _2866 = 5.809524059295654f - _2865;
            float _2867 = _2866 * _2864;
            float _2868 = _2867 + -0.42976200580596924f;
            float _2869 = _2868 * 0.25f;
            float _2870 = 1.0f - _2864;
            float _2871 = abs(_2870);
            bool _2872 = (_2871 < 0.5249999761581421f);
            float _2873 = saturate(_2864);
            float _2874 = select(_2872, _2869, _2873);
            float _2875 = _2874 / _2864;
            float _2876 = _2875 * _1857;
            float _2877 = _2875 * _1858;
            float _2878 = _2875 * _1859;
            _2880 = _2876;
            _2881 = _2877;
            _2882 = _2878;
            _2883 = _2875;
          } else {
            _2880 = _1857;
            _2881 = _1858;
            _2882 = _1859;
            _2883 = 1.0f;
          }
          bool _2884 = (_2857 == 0);
          if (!_2884) {
            bool _2886 = (_2857 == 1);
            if (!_2886) {
              bool _2888 = (_2857 == 2);
              if (_2888) {
                bool _2890 = (_2880 > 0.010591000318527222f);
                bool _2891 = (_2881 > 0.010591000318527222f);
                bool _2892 = (_2882 > 0.010591000318527222f);
                float _2893 = _2880 * 5.555555820465088f;
                float _2894 = _2881 * 5.555555820465088f;
                float _2895 = _2882 * 5.555555820465088f;
                float _2896 = _2893 + 0.052271999418735504f;
                float _2897 = _2894 + 0.052271999418735504f;
                float _2898 = _2895 + 0.052271999418735504f;
                float _2899 = log2(_2896);
                float _2900 = log2(_2897);
                float _2901 = log2(_2898);
                float _2902 = _2899 * 0.07441160827875137f;
                float _2903 = _2900 * 0.07441160827875137f;
                float _2904 = _2901 * 0.07441160827875137f;
                float _2905 = _2902 + 0.3855369985103607f;
                float _2906 = _2903 + 0.3855369985103607f;
                float _2907 = _2904 + 0.3855369985103607f;
                float _2908 = _2880 * 5.367654800415039f;
                float _2909 = _2881 * 5.367654800415039f;
                float _2910 = _2882 * 5.367654800415039f;
                float _2911 = _2908 + 0.09280899912118912f;
                float _2912 = _2909 + 0.09280899912118912f;
                float _2913 = _2910 + 0.09280899912118912f;
                float _2914 = select(_2890, _2905, _2911);
                float _2915 = select(_2891, _2906, _2912);
                float _2916 = select(_2892, _2907, _2913);
                _2946 = _2914;
                _2947 = _2915;
                _2948 = _2916;
              } else {
                _2946 = _2880;
                _2947 = _2881;
                _2948 = _2882;
              }
            } else {
              bool _2918 = (_2880 <= 0.0031308000907301903f);
              bool _2919 = (_2881 <= 0.0031308000907301903f);
              bool _2920 = (_2882 <= 0.0031308000907301903f);
              float _2921 = _2880 * 12.920000076293945f;
              float _2922 = _2881 * 12.920000076293945f;
              float _2923 = _2882 * 12.920000076293945f;
              float _2924 = abs(_2880);
              float _2925 = abs(_2881);
              float _2926 = abs(_2882);
              float _2927 = log2(_2924);
              float _2928 = log2(_2925);
              float _2929 = log2(_2926);
              float _2930 = _2927 * 0.4166666567325592f;
              float _2931 = _2928 * 0.4166666567325592f;
              float _2932 = _2929 * 0.4166666567325592f;
              float _2933 = exp2(_2930);
              float _2934 = exp2(_2931);
              float _2935 = exp2(_2932);
              float _2936 = _2933 * 1.0549999475479126f;
              float _2937 = _2934 * 1.0549999475479126f;
              float _2938 = _2935 * 1.0549999475479126f;
              float _2939 = _2936 + -0.054999999701976776f;
              float _2940 = _2937 + -0.054999999701976776f;
              float _2941 = _2938 + -0.054999999701976776f;
              float _2942 = select(_2918, _2921, _2939);
              float _2943 = select(_2919, _2922, _2940);
              float _2944 = select(_2920, _2923, _2941);
              _2946 = _2942;
              _2947 = _2943;
              _2948 = _2944;
            }
          } else {
            _2946 = _2880;
            _2947 = _2881;
            _2948 = _2882;
          }
          float _2949 = (COM_128[5].InputLutSettings_000) * _2946;
          float _2950 = (COM_128[5].InputLutSettings_000) * _2947;
          float _2951 = (COM_128[5].InputLutSettings_000) * _2948;
          float _2953 = _2949 + (COM_128[5].InputLutSettings_004);
          float _2954 = _2950 + (COM_128[5].InputLutSettings_004);
          float _2955 = _2951 + (COM_128[5].InputLutSettings_004);
          float4 _2957 = t0[5u].SampleLevel(s0, float3(_2953, _2954, _2955), 0.0f);
          bool _2961 = (_2859 == 0);
          if (!_2961) {
            bool _2963 = (_2859 == 1);
            if (!_2963) {
              bool _2965 = (_2859 == 2);
              if (_2965) {
                bool _2967 = (_2957.x > 0.1496579945087433f);
                bool _2968 = (_2957.y > 0.1496579945087433f);
                bool _2969 = (_2957.z > 0.1496579945087433f);
                float _2970 = _2957.x + -0.3855369985103607f;
                float _2971 = _2957.y + -0.3855369985103607f;
                float _2972 = _2957.z + -0.3855369985103607f;
                float _2973 = _2970 * 13.438764572143555f;
                float _2974 = _2971 * 13.438764572143555f;
                float _2975 = _2972 * 13.438764572143555f;
                float _2976 = exp2(_2973);
                float _2977 = exp2(_2974);
                float _2978 = exp2(_2975);
                float _2979 = _2976 + -2.0f;
                float _2980 = _2977 + -2.0f;
                float _2981 = _2978 + -2.0f;
                float _2982 = _2979 * 0.17999999225139618f;
                float _2983 = _2980 * 0.17999999225139618f;
                float _2984 = _2981 * 0.17999999225139618f;
                float _2985 = _2957.x + -0.09280899912118912f;
                float _2986 = _2957.y + -0.09280899912118912f;
                float _2987 = _2957.z + -0.09280899912118912f;
                float _2988 = _2985 * 0.1863010972738266f;
                float _2989 = _2986 * 0.1863010972738266f;
                float _2990 = _2987 * 0.1863010972738266f;
                float _2991 = select(_2967, _2982, _2988);
                float _2992 = select(_2968, _2983, _2989);
                float _2993 = select(_2969, _2984, _2990);
                _3023 = _2991;
                _3024 = _2992;
                _3025 = _2993;
              } else {
                _3023 = _2957.x;
                _3024 = _2957.y;
                _3025 = _2957.z;
              }
            } else {
              bool _2995 = (_2957.x <= 0.040449999272823334f);
              bool _2996 = (_2957.y <= 0.040449999272823334f);
              bool _2997 = (_2957.z <= 0.040449999272823334f);
              float _2998 = _2957.x * 0.07739938050508499f;
              float _2999 = _2957.y * 0.07739938050508499f;
              float _3000 = _2957.z * 0.07739938050508499f;
              float _3001 = _2957.x + 0.054999999701976776f;
              float _3002 = _2957.y + 0.054999999701976776f;
              float _3003 = _2957.z + 0.054999999701976776f;
              float _3004 = _3001 * 0.9478673338890076f;
              float _3005 = _3002 * 0.9478673338890076f;
              float _3006 = _3003 * 0.9478673338890076f;
              float _3007 = abs(_3004);
              float _3008 = abs(_3005);
              float _3009 = abs(_3006);
              float _3010 = log2(_3007);
              float _3011 = log2(_3008);
              float _3012 = log2(_3009);
              float _3013 = _3010 * 2.4000000953674316f;
              float _3014 = _3011 * 2.4000000953674316f;
              float _3015 = _3012 * 2.4000000953674316f;
              float _3016 = exp2(_3013);
              float _3017 = exp2(_3014);
              float _3018 = exp2(_3015);
              float _3019 = select(_2995, _2998, _3016);
              float _3020 = select(_2996, _2999, _3017);
              float _3021 = select(_2997, _3000, _3018);
              _3023 = _3019;
              _3024 = _3020;
              _3025 = _3021;
            }
          } else {
            _3023 = _2957.x;
            _3024 = _2957.y;
            _3025 = _2957.z;
          }
          float _3026 = _3023 / _2883;
          float _3027 = _3024 / _2883;
          float _3028 = _3025 / _2883;
          _3030 = _3026;
          _3031 = _3027;
          _3032 = _3028;
        } else {
          _3030 = _1857;
          _3031 = _1858;
          _3032 = _1859;
        }
        float _3035 = (COM_128[5].InputLutSettings_008) * _3030;
        float _3036 = (COM_128[5].InputLutSettings_008) * _3031;
        float _3037 = (COM_128[5].InputLutSettings_008) * _3032;
        float _3038 = _3035 + _2844;
        float _3039 = _3036 + _2845;
        float _3040 = _3037 + _2846;
        _3042 = _3038;
        _3043 = _3039;
        _3044 = _3040;
      } else {
        _3042 = _2844;
        _3043 = _2845;
        _3044 = _2846;
      }
      bool _3047 = ((uint)COM_256 > (uint)6);
      if (_3047) {
        bool _3051 = ((COM_128[6].InputLutSettings_000) > 0.0f);
        if (_3051) {
          int _3055 = (COM_128[6].InputLutSettings_012) & 15;
          int _3056 = (uint)((int)(COM_128[6].InputLutSettings_012)) >> 4;
          int _3057 = _3056 & 15;
          bool _3058 = ((uint)_3055 < (uint)2);
          if (_3058) {
            float _3060 = max(_1857, _1858);
            float _3061 = max(_3060, _1859);
            float _3062 = max(_3061, 9.999999974752427e-07f);
            float _3063 = _3062 * 1.9047620296478271f;
            float _3064 = 5.809524059295654f - _3063;
            float _3065 = _3064 * _3062;
            float _3066 = _3065 + -0.42976200580596924f;
            float _3067 = _3066 * 0.25f;
            float _3068 = 1.0f - _3062;
            float _3069 = abs(_3068);
            bool _3070 = (_3069 < 0.5249999761581421f);
            float _3071 = saturate(_3062);
            float _3072 = select(_3070, _3067, _3071);
            float _3073 = _3072 / _3062;
            float _3074 = _3073 * _1857;
            float _3075 = _3073 * _1858;
            float _3076 = _3073 * _1859;
            _3078 = _3074;
            _3079 = _3075;
            _3080 = _3076;
            _3081 = _3073;
          } else {
            _3078 = _1857;
            _3079 = _1858;
            _3080 = _1859;
            _3081 = 1.0f;
          }
          bool _3082 = (_3055 == 0);
          if (!_3082) {
            bool _3084 = (_3055 == 1);
            if (!_3084) {
              bool _3086 = (_3055 == 2);
              if (_3086) {
                bool _3088 = (_3078 > 0.010591000318527222f);
                bool _3089 = (_3079 > 0.010591000318527222f);
                bool _3090 = (_3080 > 0.010591000318527222f);
                float _3091 = _3078 * 5.555555820465088f;
                float _3092 = _3079 * 5.555555820465088f;
                float _3093 = _3080 * 5.555555820465088f;
                float _3094 = _3091 + 0.052271999418735504f;
                float _3095 = _3092 + 0.052271999418735504f;
                float _3096 = _3093 + 0.052271999418735504f;
                float _3097 = log2(_3094);
                float _3098 = log2(_3095);
                float _3099 = log2(_3096);
                float _3100 = _3097 * 0.07441160827875137f;
                float _3101 = _3098 * 0.07441160827875137f;
                float _3102 = _3099 * 0.07441160827875137f;
                float _3103 = _3100 + 0.3855369985103607f;
                float _3104 = _3101 + 0.3855369985103607f;
                float _3105 = _3102 + 0.3855369985103607f;
                float _3106 = _3078 * 5.367654800415039f;
                float _3107 = _3079 * 5.367654800415039f;
                float _3108 = _3080 * 5.367654800415039f;
                float _3109 = _3106 + 0.09280899912118912f;
                float _3110 = _3107 + 0.09280899912118912f;
                float _3111 = _3108 + 0.09280899912118912f;
                float _3112 = select(_3088, _3103, _3109);
                float _3113 = select(_3089, _3104, _3110);
                float _3114 = select(_3090, _3105, _3111);
                _3144 = _3112;
                _3145 = _3113;
                _3146 = _3114;
              } else {
                _3144 = _3078;
                _3145 = _3079;
                _3146 = _3080;
              }
            } else {
              bool _3116 = (_3078 <= 0.0031308000907301903f);
              bool _3117 = (_3079 <= 0.0031308000907301903f);
              bool _3118 = (_3080 <= 0.0031308000907301903f);
              float _3119 = _3078 * 12.920000076293945f;
              float _3120 = _3079 * 12.920000076293945f;
              float _3121 = _3080 * 12.920000076293945f;
              float _3122 = abs(_3078);
              float _3123 = abs(_3079);
              float _3124 = abs(_3080);
              float _3125 = log2(_3122);
              float _3126 = log2(_3123);
              float _3127 = log2(_3124);
              float _3128 = _3125 * 0.4166666567325592f;
              float _3129 = _3126 * 0.4166666567325592f;
              float _3130 = _3127 * 0.4166666567325592f;
              float _3131 = exp2(_3128);
              float _3132 = exp2(_3129);
              float _3133 = exp2(_3130);
              float _3134 = _3131 * 1.0549999475479126f;
              float _3135 = _3132 * 1.0549999475479126f;
              float _3136 = _3133 * 1.0549999475479126f;
              float _3137 = _3134 + -0.054999999701976776f;
              float _3138 = _3135 + -0.054999999701976776f;
              float _3139 = _3136 + -0.054999999701976776f;
              float _3140 = select(_3116, _3119, _3137);
              float _3141 = select(_3117, _3120, _3138);
              float _3142 = select(_3118, _3121, _3139);
              _3144 = _3140;
              _3145 = _3141;
              _3146 = _3142;
            }
          } else {
            _3144 = _3078;
            _3145 = _3079;
            _3146 = _3080;
          }
          float _3147 = (COM_128[6].InputLutSettings_000) * _3144;
          float _3148 = (COM_128[6].InputLutSettings_000) * _3145;
          float _3149 = (COM_128[6].InputLutSettings_000) * _3146;
          float _3151 = _3147 + (COM_128[6].InputLutSettings_004);
          float _3152 = _3148 + (COM_128[6].InputLutSettings_004);
          float _3153 = _3149 + (COM_128[6].InputLutSettings_004);
          float4 _3155 = t0[6u].SampleLevel(s0, float3(_3151, _3152, _3153), 0.0f);
          bool _3159 = (_3057 == 0);
          if (!_3159) {
            bool _3161 = (_3057 == 1);
            if (!_3161) {
              bool _3163 = (_3057 == 2);
              if (_3163) {
                bool _3165 = (_3155.x > 0.1496579945087433f);
                bool _3166 = (_3155.y > 0.1496579945087433f);
                bool _3167 = (_3155.z > 0.1496579945087433f);
                float _3168 = _3155.x + -0.3855369985103607f;
                float _3169 = _3155.y + -0.3855369985103607f;
                float _3170 = _3155.z + -0.3855369985103607f;
                float _3171 = _3168 * 13.438764572143555f;
                float _3172 = _3169 * 13.438764572143555f;
                float _3173 = _3170 * 13.438764572143555f;
                float _3174 = exp2(_3171);
                float _3175 = exp2(_3172);
                float _3176 = exp2(_3173);
                float _3177 = _3174 + -2.0f;
                float _3178 = _3175 + -2.0f;
                float _3179 = _3176 + -2.0f;
                float _3180 = _3177 * 0.17999999225139618f;
                float _3181 = _3178 * 0.17999999225139618f;
                float _3182 = _3179 * 0.17999999225139618f;
                float _3183 = _3155.x + -0.09280899912118912f;
                float _3184 = _3155.y + -0.09280899912118912f;
                float _3185 = _3155.z + -0.09280899912118912f;
                float _3186 = _3183 * 0.1863010972738266f;
                float _3187 = _3184 * 0.1863010972738266f;
                float _3188 = _3185 * 0.1863010972738266f;
                float _3189 = select(_3165, _3180, _3186);
                float _3190 = select(_3166, _3181, _3187);
                float _3191 = select(_3167, _3182, _3188);
                _3221 = _3189;
                _3222 = _3190;
                _3223 = _3191;
              } else {
                _3221 = _3155.x;
                _3222 = _3155.y;
                _3223 = _3155.z;
              }
            } else {
              bool _3193 = (_3155.x <= 0.040449999272823334f);
              bool _3194 = (_3155.y <= 0.040449999272823334f);
              bool _3195 = (_3155.z <= 0.040449999272823334f);
              float _3196 = _3155.x * 0.07739938050508499f;
              float _3197 = _3155.y * 0.07739938050508499f;
              float _3198 = _3155.z * 0.07739938050508499f;
              float _3199 = _3155.x + 0.054999999701976776f;
              float _3200 = _3155.y + 0.054999999701976776f;
              float _3201 = _3155.z + 0.054999999701976776f;
              float _3202 = _3199 * 0.9478673338890076f;
              float _3203 = _3200 * 0.9478673338890076f;
              float _3204 = _3201 * 0.9478673338890076f;
              float _3205 = abs(_3202);
              float _3206 = abs(_3203);
              float _3207 = abs(_3204);
              float _3208 = log2(_3205);
              float _3209 = log2(_3206);
              float _3210 = log2(_3207);
              float _3211 = _3208 * 2.4000000953674316f;
              float _3212 = _3209 * 2.4000000953674316f;
              float _3213 = _3210 * 2.4000000953674316f;
              float _3214 = exp2(_3211);
              float _3215 = exp2(_3212);
              float _3216 = exp2(_3213);
              float _3217 = select(_3193, _3196, _3214);
              float _3218 = select(_3194, _3197, _3215);
              float _3219 = select(_3195, _3198, _3216);
              _3221 = _3217;
              _3222 = _3218;
              _3223 = _3219;
            }
          } else {
            _3221 = _3155.x;
            _3222 = _3155.y;
            _3223 = _3155.z;
          }
          float _3224 = _3221 / _3081;
          float _3225 = _3222 / _3081;
          float _3226 = _3223 / _3081;
          _3228 = _3224;
          _3229 = _3225;
          _3230 = _3226;
        } else {
          _3228 = _1857;
          _3229 = _1858;
          _3230 = _1859;
        }
        float _3233 = (COM_128[6].InputLutSettings_008) * _3228;
        float _3234 = (COM_128[6].InputLutSettings_008) * _3229;
        float _3235 = (COM_128[6].InputLutSettings_008) * _3230;
        float _3236 = _3233 + _3042;
        float _3237 = _3234 + _3043;
        float _3238 = _3235 + _3044;
        _3240 = _3236;
        _3241 = _3237;
        _3242 = _3238;
      } else {
        _3240 = _3042;
        _3241 = _3043;
        _3242 = _3044;
      }
      bool _3245 = ((uint)COM_256 > (uint)7);
      if (_3245) {
        bool _3249 = ((COM_128[7].InputLutSettings_000) > 0.0f);
        if (_3249) {
          int _3253 = (COM_128[7].InputLutSettings_012) & 15;
          int _3254 = (uint)((int)(COM_128[7].InputLutSettings_012)) >> 4;
          int _3255 = _3254 & 15;
          bool _3256 = ((uint)_3253 < (uint)2);
          if (_3256) {
            float _3258 = max(_1857, _1858);
            float _3259 = max(_3258, _1859);
            float _3260 = max(_3259, 9.999999974752427e-07f);
            float _3261 = _3260 * 1.9047620296478271f;
            float _3262 = 5.809524059295654f - _3261;
            float _3263 = _3262 * _3260;
            float _3264 = _3263 + -0.42976200580596924f;
            float _3265 = _3264 * 0.25f;
            float _3266 = 1.0f - _3260;
            float _3267 = abs(_3266);
            bool _3268 = (_3267 < 0.5249999761581421f);
            float _3269 = saturate(_3260);
            float _3270 = select(_3268, _3265, _3269);
            float _3271 = _3270 / _3260;
            float _3272 = _3271 * _1857;
            float _3273 = _3271 * _1858;
            float _3274 = _3271 * _1859;
            _3276 = _3272;
            _3277 = _3273;
            _3278 = _3274;
            _3279 = _3271;
          } else {
            _3276 = _1857;
            _3277 = _1858;
            _3278 = _1859;
            _3279 = 1.0f;
          }
          bool _3280 = (_3253 == 0);
          if (!_3280) {
            bool _3282 = (_3253 == 1);
            if (!_3282) {
              bool _3284 = (_3253 == 2);
              if (_3284) {
                bool _3286 = (_3276 > 0.010591000318527222f);
                bool _3287 = (_3277 > 0.010591000318527222f);
                bool _3288 = (_3278 > 0.010591000318527222f);
                float _3289 = _3276 * 5.555555820465088f;
                float _3290 = _3277 * 5.555555820465088f;
                float _3291 = _3278 * 5.555555820465088f;
                float _3292 = _3289 + 0.052271999418735504f;
                float _3293 = _3290 + 0.052271999418735504f;
                float _3294 = _3291 + 0.052271999418735504f;
                float _3295 = log2(_3292);
                float _3296 = log2(_3293);
                float _3297 = log2(_3294);
                float _3298 = _3295 * 0.07441160827875137f;
                float _3299 = _3296 * 0.07441160827875137f;
                float _3300 = _3297 * 0.07441160827875137f;
                float _3301 = _3298 + 0.3855369985103607f;
                float _3302 = _3299 + 0.3855369985103607f;
                float _3303 = _3300 + 0.3855369985103607f;
                float _3304 = _3276 * 5.367654800415039f;
                float _3305 = _3277 * 5.367654800415039f;
                float _3306 = _3278 * 5.367654800415039f;
                float _3307 = _3304 + 0.09280899912118912f;
                float _3308 = _3305 + 0.09280899912118912f;
                float _3309 = _3306 + 0.09280899912118912f;
                float _3310 = select(_3286, _3301, _3307);
                float _3311 = select(_3287, _3302, _3308);
                float _3312 = select(_3288, _3303, _3309);
                _3342 = _3310;
                _3343 = _3311;
                _3344 = _3312;
              } else {
                _3342 = _3276;
                _3343 = _3277;
                _3344 = _3278;
              }
            } else {
              bool _3314 = (_3276 <= 0.0031308000907301903f);
              bool _3315 = (_3277 <= 0.0031308000907301903f);
              bool _3316 = (_3278 <= 0.0031308000907301903f);
              float _3317 = _3276 * 12.920000076293945f;
              float _3318 = _3277 * 12.920000076293945f;
              float _3319 = _3278 * 12.920000076293945f;
              float _3320 = abs(_3276);
              float _3321 = abs(_3277);
              float _3322 = abs(_3278);
              float _3323 = log2(_3320);
              float _3324 = log2(_3321);
              float _3325 = log2(_3322);
              float _3326 = _3323 * 0.4166666567325592f;
              float _3327 = _3324 * 0.4166666567325592f;
              float _3328 = _3325 * 0.4166666567325592f;
              float _3329 = exp2(_3326);
              float _3330 = exp2(_3327);
              float _3331 = exp2(_3328);
              float _3332 = _3329 * 1.0549999475479126f;
              float _3333 = _3330 * 1.0549999475479126f;
              float _3334 = _3331 * 1.0549999475479126f;
              float _3335 = _3332 + -0.054999999701976776f;
              float _3336 = _3333 + -0.054999999701976776f;
              float _3337 = _3334 + -0.054999999701976776f;
              float _3338 = select(_3314, _3317, _3335);
              float _3339 = select(_3315, _3318, _3336);
              float _3340 = select(_3316, _3319, _3337);
              _3342 = _3338;
              _3343 = _3339;
              _3344 = _3340;
            }
          } else {
            _3342 = _3276;
            _3343 = _3277;
            _3344 = _3278;
          }
          float _3345 = (COM_128[7].InputLutSettings_000) * _3342;
          float _3346 = (COM_128[7].InputLutSettings_000) * _3343;
          float _3347 = (COM_128[7].InputLutSettings_000) * _3344;
          float _3349 = _3345 + (COM_128[7].InputLutSettings_004);
          float _3350 = _3346 + (COM_128[7].InputLutSettings_004);
          float _3351 = _3347 + (COM_128[7].InputLutSettings_004);
          float4 _3353 = t0[7u].SampleLevel(s0, float3(_3349, _3350, _3351), 0.0f);
          bool _3357 = (_3255 == 0);
          if (!_3357) {
            bool _3359 = (_3255 == 1);
            if (!_3359) {
              bool _3361 = (_3255 == 2);
              if (_3361) {
                bool _3363 = (_3353.x > 0.1496579945087433f);
                bool _3364 = (_3353.y > 0.1496579945087433f);
                bool _3365 = (_3353.z > 0.1496579945087433f);
                float _3366 = _3353.x + -0.3855369985103607f;
                float _3367 = _3353.y + -0.3855369985103607f;
                float _3368 = _3353.z + -0.3855369985103607f;
                float _3369 = _3366 * 13.438764572143555f;
                float _3370 = _3367 * 13.438764572143555f;
                float _3371 = _3368 * 13.438764572143555f;
                float _3372 = exp2(_3369);
                float _3373 = exp2(_3370);
                float _3374 = exp2(_3371);
                float _3375 = _3372 + -2.0f;
                float _3376 = _3373 + -2.0f;
                float _3377 = _3374 + -2.0f;
                float _3378 = _3375 * 0.17999999225139618f;
                float _3379 = _3376 * 0.17999999225139618f;
                float _3380 = _3377 * 0.17999999225139618f;
                float _3381 = _3353.x + -0.09280899912118912f;
                float _3382 = _3353.y + -0.09280899912118912f;
                float _3383 = _3353.z + -0.09280899912118912f;
                float _3384 = _3381 * 0.1863010972738266f;
                float _3385 = _3382 * 0.1863010972738266f;
                float _3386 = _3383 * 0.1863010972738266f;
                float _3387 = select(_3363, _3378, _3384);
                float _3388 = select(_3364, _3379, _3385);
                float _3389 = select(_3365, _3380, _3386);
                _3419 = _3387;
                _3420 = _3388;
                _3421 = _3389;
              } else {
                _3419 = _3353.x;
                _3420 = _3353.y;
                _3421 = _3353.z;
              }
            } else {
              bool _3391 = (_3353.x <= 0.040449999272823334f);
              bool _3392 = (_3353.y <= 0.040449999272823334f);
              bool _3393 = (_3353.z <= 0.040449999272823334f);
              float _3394 = _3353.x * 0.07739938050508499f;
              float _3395 = _3353.y * 0.07739938050508499f;
              float _3396 = _3353.z * 0.07739938050508499f;
              float _3397 = _3353.x + 0.054999999701976776f;
              float _3398 = _3353.y + 0.054999999701976776f;
              float _3399 = _3353.z + 0.054999999701976776f;
              float _3400 = _3397 * 0.9478673338890076f;
              float _3401 = _3398 * 0.9478673338890076f;
              float _3402 = _3399 * 0.9478673338890076f;
              float _3403 = abs(_3400);
              float _3404 = abs(_3401);
              float _3405 = abs(_3402);
              float _3406 = log2(_3403);
              float _3407 = log2(_3404);
              float _3408 = log2(_3405);
              float _3409 = _3406 * 2.4000000953674316f;
              float _3410 = _3407 * 2.4000000953674316f;
              float _3411 = _3408 * 2.4000000953674316f;
              float _3412 = exp2(_3409);
              float _3413 = exp2(_3410);
              float _3414 = exp2(_3411);
              float _3415 = select(_3391, _3394, _3412);
              float _3416 = select(_3392, _3395, _3413);
              float _3417 = select(_3393, _3396, _3414);
              _3419 = _3415;
              _3420 = _3416;
              _3421 = _3417;
            }
          } else {
            _3419 = _3353.x;
            _3420 = _3353.y;
            _3421 = _3353.z;
          }
          float _3422 = _3419 / _3279;
          float _3423 = _3420 / _3279;
          float _3424 = _3421 / _3279;
          _3426 = _3422;
          _3427 = _3423;
          _3428 = _3424;
        } else {
          _3426 = _1857;
          _3427 = _1858;
          _3428 = _1859;
        }
        float _3431 = (COM_128[7].InputLutSettings_008) * _3426;
        float _3432 = (COM_128[7].InputLutSettings_008) * _3427;
        float _3433 = (COM_128[7].InputLutSettings_008) * _3428;
        float _3434 = _3431 + _3240;
        float _3435 = _3432 + _3241;
        float _3436 = _3433 + _3242;
        _3438 = _3434;
        _3439 = _3435;
        _3440 = _3436;
      } else {
        _3438 = _3240;
        _3439 = _3241;
        _3440 = _3242;
      }
    } else {
      _3438 = _1857;
      _3439 = _1858;
      _3440 = _1859;
    }
  } else {
    _3438 = _1857;
    _3439 = _1858;
    _3440 = _1859;
  }
  bool _3443 = (COM_276 == 0);
  bool _3445 = (COM_284 == 1);
  bool _3446 = _3443 && _3445;
  if (_3446) {
    float _3448 = _3438 * 0.6274020075798035f;
    float _3449 = mad(0.3292919993400574f, _3439, _3448);
    float _3450 = mad(0.04330600053071976f, _3440, _3449);
    float _3451 = _3438 * 0.06909500062465668f;
    float _3452 = mad(0.919543981552124f, _3439, _3451);
    float _3453 = mad(0.011359999887645245f, _3440, _3452);
    float _3454 = _3438 * 0.016394000500440598f;
    float _3455 = mad(0.08802799880504608f, _3439, _3454);
    float _3456 = mad(0.8955780267715454f, _3440, _3455);
    _3458 = _3450;
    _3459 = _3453;
    _3460 = _3456;
  } else {
    _3458 = _3438;
    _3459 = _3439;
    _3460 = _3440;
  }
  int _3461 = asint(_3458);
  int _3462 = asint(_3459);
  int _3463 = asint(_3460);
  uint _3464 = _3461 + 65536u;
  uint _3465 = _3462 + 65536u;
  uint _3466 = _3463 + 131072u;
  float _3467 = asfloat(_3464);
  float _3468 = asfloat(_3465);
  float _3469 = asfloat(_3466);
  u0[int3((uint)(SV_DispatchThreadID.x), (uint)(SV_DispatchThreadID.y), (uint)(SV_DispatchThreadID.z))] = float4(_3467, _3468, _3469, 0.0f);
}
