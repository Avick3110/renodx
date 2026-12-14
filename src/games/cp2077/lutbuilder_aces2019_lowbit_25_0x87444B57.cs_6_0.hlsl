// Cyberpunk 2077 2.5: LUT builder ACES2019 lowbit, vanilla 1:1 baseline (no RenoDX changes).
// 0x87444B57 cs_6_0, decompiled from the game bytecode with RenoDX decomp.exe;
// original bytecode and raw decompiler output live outside src/ in tmp/cp2077/original/ (0x87444B57.cs.cso, 0x87444B57.cs_6_0.hlsl).
// Decompiler fixes (a rewritten line keeps the decompiler version as a comment above it):
//   - 3 x duplicate nested struct definition (TsPoint, Chromaticities) inside cb6: later copies reuse the first definition (same layout)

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
  struct STonemappingACES2019 {
    struct TsIOCurve {
      float4 TsIOCurve_000[2];
      float4 TsIOCurve_032[2];
    } STonemappingACES2019_000;
    struct TsPoint {
      float TsPoint_000;
      float TsPoint_004;
      float TsPoint_008;
      int TsPoint_012;
    } STonemappingACES2019_064;
    TsPoint STonemappingACES2019_080;
    TsPoint STonemappingACES2019_096;
    struct Chromaticities {
      float2 Chromaticities_000;
      float2 Chromaticities_008;
      float2 Chromaticities_016;
      float2 Chromaticities_024;
    } STonemappingACES2019_112;
    Chromaticities STonemappingACES2019_144;
    float STonemappingACES2019_176;
    float STonemappingACES2019_180;
    float STonemappingACES2019_184;
    int STonemappingACES2019_188;
    int STonemappingACES2019_192;
    int STonemappingACES2019_196;
    int STonemappingACES2019_200;
    int STonemappingACES2019_204;
    int STonemappingACES2019_208;
    int STonemappingACES2019_212;
    int2 STonemappingACES2019_216;
  } COM_128 : packoffset(c008.x);
  struct InputLutSettings {
    float InputLutSettings_000;
    float InputLutSettings_004;
    float InputLutSettings_008;
    int InputLutSettings_012;
  } COM_352[8] : packoffset(c022.x);
  int COM_480 : packoffset(c030.x);
  int COM_484 : packoffset(c030.y);
  float COM_488 : packoffset(c030.z);
  float COM_492 : packoffset(c030.w);
  int COM_496 : packoffset(c031.x);
  int COM_500 : packoffset(c031.y);
  float COM_504 : packoffset(c031.z);
  int COM_508 : packoffset(c031.w);
  float COM_512 : packoffset(c032.x);
  float3 COM_516 : packoffset(c032.y);
};

SamplerState s0 : register(s0);

[numthreads(8, 8, 8)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  float _7[6];
  float _8[6];
  float _9 = float((uint)SV_DispatchThreadID.x);
  float _10 = float((uint)SV_DispatchThreadID.y);
  float _11 = float((uint)SV_DispatchThreadID.z);
  uint _14 = (int)(COM_484) + -1u;
  float _15 = float((uint)_14);
  float _16 = _9 / _15;
  float _17 = _10 / _15;
  float _18 = _11 / _15;
  float _21 = _16 - COM_492;
  float _22 = _17 - COM_492;
  float _23 = _18 - COM_492;
  float _25 = _21 / COM_488;
  float _26 = _22 / COM_488;
  float _27 = _23 / COM_488;
  float _28 = exp2(_25);
  float _29 = exp2(_26);
  float _30 = exp2(_27);
  float _35 = COM_000.SColorGrading_108 - COM_000.SColorGrading_092;
  float _36 = 1.0f - COM_000.SColorGrading_108;
  float _37 = _28 / COM_000.SColorGrading_092;
  float _38 = _29 / COM_000.SColorGrading_092;
  float _39 = _30 / COM_000.SColorGrading_092;
  float _44 = 1.0f - COM_000.SColorGrading_064.x;
  float _45 = 1.0f - COM_000.SColorGrading_064.y;
  float _46 = 1.0f - COM_000.SColorGrading_064.z;
  float _47 = _44 * _37;
  float _48 = _45 * _38;
  float _49 = _46 * _39;
  float _50 = _47 + COM_000.SColorGrading_064.x;
  float _51 = _48 + COM_000.SColorGrading_064.y;
  float _52 = _49 + COM_000.SColorGrading_064.z;
  float _53 = _28 - COM_000.SColorGrading_092;
  float _54 = _29 - COM_000.SColorGrading_092;
  float _55 = _30 - COM_000.SColorGrading_092;
  float _56 = _53 / _35;
  float _57 = _54 / _35;
  float _58 = _55 / _35;
  float _62 = COM_000.SColorGrading_080.x + 1.0f;
  float _63 = COM_000.SColorGrading_080.y + 1.0f;
  float _64 = COM_000.SColorGrading_080.z + 1.0f;
  float _65 = _56 * _35;
  float _66 = _65 * _62;
  float _67 = _57 * _35;
  float _68 = _67 * _63;
  float _69 = _58 * _35;
  float _70 = _69 * _64;
  float _71 = _66 + COM_000.SColorGrading_092;
  float _72 = _68 + COM_000.SColorGrading_092;
  float _73 = _70 + COM_000.SColorGrading_092;
  float _74 = _28 - COM_000.SColorGrading_108;
  float _75 = _29 - COM_000.SColorGrading_108;
  float _76 = _30 - COM_000.SColorGrading_108;
  float _77 = _74 / _36;
  float _78 = _75 / _36;
  float _79 = _76 / _36;
  float _83 = COM_000.SColorGrading_096.x + 1.0f;
  float _84 = COM_000.SColorGrading_096.y + 1.0f;
  float _85 = COM_000.SColorGrading_096.z + 1.0f;
  float _86 = _77 * _36;
  float _87 = _86 * _83;
  float _88 = _78 * _36;
  float _89 = _88 * _84;
  float _90 = _79 * _36;
  float _91 = _90 * _85;
  float _92 = _87 + COM_000.SColorGrading_108;
  float _93 = _89 + COM_000.SColorGrading_108;
  float _94 = _91 + COM_000.SColorGrading_108;
  bool _95 = (_28 < COM_000.SColorGrading_092);
  bool _96 = (_29 < COM_000.SColorGrading_092);
  bool _97 = (_30 < COM_000.SColorGrading_092);
  float _98 = float((bool)_95);
  float _99 = float((bool)_96);
  float _100 = float((bool)_97);
  float _101 = _98 * COM_000.SColorGrading_092;
  float _102 = _101 * _50;
  float _103 = _99 * COM_000.SColorGrading_092;
  float _104 = _103 * _51;
  float _105 = _100 * COM_000.SColorGrading_092;
  float _106 = _105 * _52;
  bool _107 = (_28 >= COM_000.SColorGrading_092);
  bool _108 = (_29 >= COM_000.SColorGrading_092);
  bool _109 = (_30 >= COM_000.SColorGrading_092);
  bool _110 = (_28 <= COM_000.SColorGrading_108);
  bool _111 = (_29 <= COM_000.SColorGrading_108);
  bool _112 = (_30 <= COM_000.SColorGrading_108);
  bool _113 = _107 && _110;
  bool _114 = _108 && _111;
  bool _115 = _109 && _112;
  float _116 = float((bool)_113);
  float _117 = float((bool)_114);
  float _118 = float((bool)_115);
  float _119 = _71 * _116;
  float _120 = _72 * _117;
  float _121 = _73 * _118;
  float _122 = _119 + _102;
  float _123 = _120 + _104;
  float _124 = _121 + _106;
  bool _125 = (_28 > COM_000.SColorGrading_108);
  bool _126 = (_29 > COM_000.SColorGrading_108);
  bool _127 = (_30 > COM_000.SColorGrading_108);
  float _128 = float((bool)_125);
  float _129 = float((bool)_126);
  float _130 = float((bool)_127);
  float _131 = _92 * _128;
  float _132 = _93 * _129;
  float _133 = _94 * _130;
  float _134 = _122 + _131;
  float _135 = _123 + _132;
  float _136 = _124 + _133;
  float _149 = 1.0f - _134;
  float _150 = 1.0f - _135;
  float _151 = 1.0f - _136;
  float _152 = _149 * COM_000.SColorGrading_000.x;
  float _153 = _150 * COM_000.SColorGrading_000.y;
  float _154 = _151 * COM_000.SColorGrading_000.z;
  float _155 = _152 + _134;
  float _156 = _153 + _135;
  float _157 = _154 + _136;
  float _158 = _155 * COM_000.SColorGrading_032.x;
  float _159 = _156 * COM_000.SColorGrading_032.y;
  float _160 = _157 * COM_000.SColorGrading_032.z;
  float _165 = _158 + COM_000.SColorGrading_048.x;
  float _166 = _159 + COM_000.SColorGrading_048.y;
  float _167 = _160 + COM_000.SColorGrading_048.z;
  float _168 = max(_165, 0.0f);
  float _169 = max(_166, 0.0f);
  float _170 = max(_167, 0.0f);
  float _171 = log2(_168);
  float _172 = log2(_169);
  float _173 = log2(_170);
  float _174 = _171 * COM_000.SColorGrading_016.x;
  float _175 = _172 * COM_000.SColorGrading_016.y;
  float _176 = _173 * COM_000.SColorGrading_016.z;
  float _177 = exp2(_174);
  float _178 = exp2(_175);
  float _179 = exp2(_176);
  float _181 = _177 - COM_000.SColorGrading_076;
  float _182 = _178 - COM_000.SColorGrading_076;
  float _183 = _179 - COM_000.SColorGrading_076;
  float _186 = _181 * COM_000.SColorGrading_112;
  float _187 = _182 * COM_000.SColorGrading_112;
  float _188 = _183 * COM_000.SColorGrading_112;
  float _189 = _186 + COM_000.SColorGrading_076;
  float _190 = _187 + COM_000.SColorGrading_076;
  float _191 = _188 + COM_000.SColorGrading_076;
  float _193 = sin(COM_000.SColorGrading_120);
  float _194 = cos(COM_000.SColorGrading_120);
  float _195 = -0.0f - _193;
  float _196 = _193 * 0.8164966106414795f;
  float _197 = _194 * -0.40824830532073975f;
  float _198 = mad(0.7071067690849304f, _195, _197);
  float _199 = _193 * -0.40824830532073975f;
  float _200 = mad(0.7071067690849304f, _194, _199);
  float _201 = mad(-0.7071067690849304f, _195, _197);
  float _202 = mad(-0.7071067690849304f, _194, _199);
  float _203 = _194 * 0.6910010576248169f;
  float _204 = mad(_196, -0.37264999747276306f, _203);
  float _205 = mad(0.5352036952972412f, 0.5773500204086304f, _204);
  float _206 = _194 * -0.30899497866630554f;
  float _207 = mad(_196, 0.33445999026298523f, _206);
  float _208 = mad(0.5352036952972412f, 0.5773500204086304f, _207);
  float _209 = mad(_196, -1.0797499418258667f, _206);
  float _210 = mad(0.5352036952972412f, 0.5773500204086304f, _209);
  float _211 = _198 * 0.8463000059127808f;
  float _212 = mad(_200, -0.37264999747276306f, _211);
  float _213 = mad(1.0548189878463745f, 0.5773500204086304f, _212);
  float _214 = _198 * -0.3784399926662445f;
  float _215 = mad(_200, 0.33445999026298523f, _214);
  float _216 = mad(1.0548189878463745f, 0.5773500204086304f, _215);
  float _217 = mad(_200, -1.0797499418258667f, _214);
  float _218 = mad(1.0548189878463745f, 0.5773500204086304f, _217);
  float _219 = _201 * 0.8463000059127808f;
  float _220 = mad(_202, -0.37264999747276306f, _219);
  float _221 = mad(0.1420280933380127f, 0.5773500204086304f, _220);
  float _222 = _201 * -0.3784399926662445f;
  float _223 = mad(_202, 0.33445999026298523f, _222);
  float _224 = mad(0.1420280933380127f, 0.5773500204086304f, _223);
  float _225 = mad(_202, -1.0797499418258667f, _222);
  float _226 = mad(0.1420280933380127f, 0.5773500204086304f, _225);
  float _228 = 1.0f - COM_000.SColorGrading_116;
  float _229 = _228 * 0.29899999499320984f;
  float _230 = _229 + COM_000.SColorGrading_116;
  float _231 = _228 * 0.5870000123977661f;
  float _232 = _231 + COM_000.SColorGrading_116;
  float _233 = _228 * 0.11400000005960464f;
  float _234 = _233 + COM_000.SColorGrading_116;
  float _235 = _230 * _205;
  float _236 = mad(_208, _231, _235);
  float _237 = mad(_210, _233, _236);
  float _238 = _229 * _205;
  float _239 = mad(_208, _232, _238);
  float _240 = mad(_210, _233, _239);
  float _241 = mad(_208, _231, _238);
  float _242 = mad(_210, _234, _241);
  float _243 = _230 * _213;
  float _244 = mad(_216, _231, _243);
  float _245 = mad(_218, _233, _244);
  float _246 = _229 * _213;
  float _247 = mad(_216, _232, _246);
  float _248 = mad(_218, _233, _247);
  float _249 = mad(_216, _231, _246);
  float _250 = mad(_218, _234, _249);
  float _251 = _230 * _221;
  float _252 = mad(_224, _231, _251);
  float _253 = mad(_226, _233, _252);
  float _254 = _229 * _221;
  float _255 = mad(_224, _232, _254);
  float _256 = mad(_226, _233, _255);
  float _257 = mad(_224, _231, _254);
  float _258 = mad(_226, _234, _257);
  float _259 = _237 * _189;
  float _260 = mad(_190, _245, _259);
  float _261 = mad(_191, _253, _260);
  float _262 = _240 * _189;
  float _263 = mad(_190, _248, _262);
  float _264 = mad(_191, _256, _263);
  float _265 = _242 * _189;
  float _266 = mad(_190, _250, _265);
  float _267 = mad(_191, _258, _266);
  float _269 = COM_000.SColorGrading_060 + _261;
  float _270 = COM_000.SColorGrading_060 + _264;
  float _271 = COM_000.SColorGrading_060 + _267;
  bool _274 = (COM_500 != 1);
  bool _276 = (COM_480 == 0);
  bool _277 = _274 || _276;
  float _308;
  float _309;
  float _310;
  float _311;
  float _374;
  float _375;
  float _376;
  float _451;
  float _452;
  float _453;
  float _458;
  float _459;
  float _460;
  float _499;
  float _500;
  float _501;
  float _502;
  float _565;
  float _566;
  float _567;
  float _642;
  float _643;
  float _644;
  float _649;
  float _650;
  float _651;
  float _661;
  float _662;
  float _663;
  float _697;
  float _698;
  float _699;
  float _700;
  float _763;
  float _764;
  float _765;
  float _840;
  float _841;
  float _842;
  float _847;
  float _848;
  float _849;
  float _859;
  float _860;
  float _861;
  float _895;
  float _896;
  float _897;
  float _898;
  float _961;
  float _962;
  float _963;
  float _1038;
  float _1039;
  float _1040;
  float _1045;
  float _1046;
  float _1047;
  float _1057;
  float _1058;
  float _1059;
  float _1093;
  float _1094;
  float _1095;
  float _1096;
  float _1159;
  float _1160;
  float _1161;
  float _1236;
  float _1237;
  float _1238;
  float _1243;
  float _1244;
  float _1245;
  float _1255;
  float _1256;
  float _1257;
  float _1291;
  float _1292;
  float _1293;
  float _1294;
  float _1357;
  float _1358;
  float _1359;
  float _1434;
  float _1435;
  float _1436;
  float _1441;
  float _1442;
  float _1443;
  float _1453;
  float _1454;
  float _1455;
  float _1489;
  float _1490;
  float _1491;
  float _1492;
  float _1555;
  float _1556;
  float _1557;
  float _1632;
  float _1633;
  float _1634;
  float _1639;
  float _1640;
  float _1641;
  float _1651;
  float _1652;
  float _1653;
  float _1687;
  float _1688;
  float _1689;
  float _1690;
  float _1753;
  float _1754;
  float _1755;
  float _1830;
  float _1831;
  float _1832;
  float _1837;
  float _1838;
  float _1839;
  float _1849;
  float _1850;
  float _1851;
  float _2098;
  float _2099;
  float _2100;
  float _2101;
  float _2137;
  float _2138;
  float _2139;
  float _2140;
  float _2162;
  float _2236;
  float _2269;
  float _2281;
  float _2320;
  float _2357;
  float _2358;
  float _2359;
  float _2427;
  float _2495;
  float _2563;
  float _2609;
  float _2610;
  float _2611;
  float _2803;
  float _2804;
  float _2805;
  float _2843;
  float _2860;
  float _2877;
  float _2878;
  float _2879;
  float _2880;
  float _2885;
  float _2886;
  float _2887;
  float _3043;
  float _3054;
  float _3168;
  float _3169;
  float _3170;
  float _3266;
  float _3267;
  float _3268;
  float _3322;
  float _3323;
  float _3324;
  float _3325;
  float _3388;
  float _3389;
  float _3390;
  float _3465;
  float _3466;
  float _3467;
  float _3472;
  float _3473;
  float _3474;
  float _3513;
  float _3514;
  float _3515;
  float _3516;
  float _3579;
  float _3580;
  float _3581;
  float _3656;
  float _3657;
  float _3658;
  float _3663;
  float _3664;
  float _3665;
  float _3675;
  float _3676;
  float _3677;
  float _3711;
  float _3712;
  float _3713;
  float _3714;
  float _3777;
  float _3778;
  float _3779;
  float _3854;
  float _3855;
  float _3856;
  float _3861;
  float _3862;
  float _3863;
  float _3873;
  float _3874;
  float _3875;
  float _3909;
  float _3910;
  float _3911;
  float _3912;
  float _3975;
  float _3976;
  float _3977;
  float _4052;
  float _4053;
  float _4054;
  float _4059;
  float _4060;
  float _4061;
  float _4071;
  float _4072;
  float _4073;
  float _4107;
  float _4108;
  float _4109;
  float _4110;
  float _4173;
  float _4174;
  float _4175;
  float _4250;
  float _4251;
  float _4252;
  float _4257;
  float _4258;
  float _4259;
  float _4269;
  float _4270;
  float _4271;
  float _4305;
  float _4306;
  float _4307;
  float _4308;
  float _4371;
  float _4372;
  float _4373;
  float _4448;
  float _4449;
  float _4450;
  float _4455;
  float _4456;
  float _4457;
  float _4467;
  float _4468;
  float _4469;
  float _4503;
  float _4504;
  float _4505;
  float _4506;
  float _4569;
  float _4570;
  float _4571;
  float _4646;
  float _4647;
  float _4648;
  float _4653;
  float _4654;
  float _4655;
  float _4665;
  float _4666;
  float _4667;
  float _4701;
  float _4702;
  float _4703;
  float _4704;
  float _4767;
  float _4768;
  float _4769;
  float _4844;
  float _4845;
  float _4846;
  float _4851;
  float _4852;
  float _4853;
  float _4863;
  float _4864;
  float _4865;
  float _4883;
  float _4884;
  float _4885;
  if (!_277) {
    bool _281 = ((COM_352[0].InputLutSettings_000) > 0.0f);
    if (_281) {
      int _285 = (COM_352[0].InputLutSettings_012) & 15;
      int _286 = (uint)((int)(COM_352[0].InputLutSettings_012)) >> 4;
      int _287 = _286 & 15;
      bool _288 = ((uint)_285 < (uint)2);
      if (_288) {
        float _290 = max(_269, _270);
        float _291 = max(_290, _271);
        float _292 = max(_291, 9.999999974752427e-07f);
        float _293 = _292 * 1.9047620296478271f;
        float _294 = 5.809524059295654f - _293;
        float _295 = _294 * _292;
        float _296 = _295 + -0.42976200580596924f;
        float _297 = _296 * 0.25f;
        float _298 = 1.0f - _292;
        float _299 = abs(_298);
        bool _300 = (_299 < 0.5249999761581421f);
        float _301 = saturate(_292);
        float _302 = select(_300, _297, _301);
        float _303 = _302 / _292;
        float _304 = _303 * _269;
        float _305 = _303 * _270;
        float _306 = _303 * _271;
        _308 = _304;
        _309 = _305;
        _310 = _306;
        _311 = _303;
      } else {
        _308 = _269;
        _309 = _270;
        _310 = _271;
        _311 = 1.0f;
      }
      bool _312 = (_285 == 0);
      if (!_312) {
        bool _314 = (_285 == 1);
        if (!_314) {
          bool _316 = (_285 == 2);
          if (_316) {
            bool _318 = (_308 > 0.010591000318527222f);
            bool _319 = (_309 > 0.010591000318527222f);
            bool _320 = (_310 > 0.010591000318527222f);
            float _321 = _308 * 5.555555820465088f;
            float _322 = _309 * 5.555555820465088f;
            float _323 = _310 * 5.555555820465088f;
            float _324 = _321 + 0.052271999418735504f;
            float _325 = _322 + 0.052271999418735504f;
            float _326 = _323 + 0.052271999418735504f;
            float _327 = log2(_324);
            float _328 = log2(_325);
            float _329 = log2(_326);
            float _330 = _327 * 0.07441160827875137f;
            float _331 = _328 * 0.07441160827875137f;
            float _332 = _329 * 0.07441160827875137f;
            float _333 = _330 + 0.3855369985103607f;
            float _334 = _331 + 0.3855369985103607f;
            float _335 = _332 + 0.3855369985103607f;
            float _336 = _308 * 5.367654800415039f;
            float _337 = _309 * 5.367654800415039f;
            float _338 = _310 * 5.367654800415039f;
            float _339 = _336 + 0.09280899912118912f;
            float _340 = _337 + 0.09280899912118912f;
            float _341 = _338 + 0.09280899912118912f;
            float _342 = select(_318, _333, _339);
            float _343 = select(_319, _334, _340);
            float _344 = select(_320, _335, _341);
            _374 = _342;
            _375 = _343;
            _376 = _344;
          } else {
            _374 = _308;
            _375 = _309;
            _376 = _310;
          }
        } else {
          bool _346 = (_308 <= 0.0031308000907301903f);
          bool _347 = (_309 <= 0.0031308000907301903f);
          bool _348 = (_310 <= 0.0031308000907301903f);
          float _349 = _308 * 12.920000076293945f;
          float _350 = _309 * 12.920000076293945f;
          float _351 = _310 * 12.920000076293945f;
          float _352 = abs(_308);
          float _353 = abs(_309);
          float _354 = abs(_310);
          float _355 = log2(_352);
          float _356 = log2(_353);
          float _357 = log2(_354);
          float _358 = _355 * 0.4166666567325592f;
          float _359 = _356 * 0.4166666567325592f;
          float _360 = _357 * 0.4166666567325592f;
          float _361 = exp2(_358);
          float _362 = exp2(_359);
          float _363 = exp2(_360);
          float _364 = _361 * 1.0549999475479126f;
          float _365 = _362 * 1.0549999475479126f;
          float _366 = _363 * 1.0549999475479126f;
          float _367 = _364 + -0.054999999701976776f;
          float _368 = _365 + -0.054999999701976776f;
          float _369 = _366 + -0.054999999701976776f;
          float _370 = select(_346, _349, _367);
          float _371 = select(_347, _350, _368);
          float _372 = select(_348, _351, _369);
          _374 = _370;
          _375 = _371;
          _376 = _372;
        }
      } else {
        _374 = _308;
        _375 = _309;
        _376 = _310;
      }
      float _377 = (COM_352[0].InputLutSettings_000) * _374;
      float _378 = (COM_352[0].InputLutSettings_000) * _375;
      float _379 = (COM_352[0].InputLutSettings_000) * _376;
      float _381 = _377 + (COM_352[0].InputLutSettings_004);
      float _382 = _378 + (COM_352[0].InputLutSettings_004);
      float _383 = _379 + (COM_352[0].InputLutSettings_004);
      float4 _385 = t0[0u].SampleLevel(s0, float3(_381, _382, _383), 0.0f);
      bool _389 = (_287 == 0);
      if (!_389) {
        bool _391 = (_287 == 1);
        if (!_391) {
          bool _393 = (_287 == 2);
          if (_393) {
            bool _395 = (_385.x > 0.1496579945087433f);
            bool _396 = (_385.y > 0.1496579945087433f);
            bool _397 = (_385.z > 0.1496579945087433f);
            float _398 = _385.x + -0.3855369985103607f;
            float _399 = _385.y + -0.3855369985103607f;
            float _400 = _385.z + -0.3855369985103607f;
            float _401 = _398 * 13.438764572143555f;
            float _402 = _399 * 13.438764572143555f;
            float _403 = _400 * 13.438764572143555f;
            float _404 = exp2(_401);
            float _405 = exp2(_402);
            float _406 = exp2(_403);
            float _407 = _404 + -2.0f;
            float _408 = _405 + -2.0f;
            float _409 = _406 + -2.0f;
            float _410 = _407 * 0.17999999225139618f;
            float _411 = _408 * 0.17999999225139618f;
            float _412 = _409 * 0.17999999225139618f;
            float _413 = _385.x + -0.09280899912118912f;
            float _414 = _385.y + -0.09280899912118912f;
            float _415 = _385.z + -0.09280899912118912f;
            float _416 = _413 * 0.1863010972738266f;
            float _417 = _414 * 0.1863010972738266f;
            float _418 = _415 * 0.1863010972738266f;
            float _419 = select(_395, _410, _416);
            float _420 = select(_396, _411, _417);
            float _421 = select(_397, _412, _418);
            _451 = _419;
            _452 = _420;
            _453 = _421;
          } else {
            _451 = _385.x;
            _452 = _385.y;
            _453 = _385.z;
          }
        } else {
          bool _423 = (_385.x <= 0.040449999272823334f);
          bool _424 = (_385.y <= 0.040449999272823334f);
          bool _425 = (_385.z <= 0.040449999272823334f);
          float _426 = _385.x * 0.07739938050508499f;
          float _427 = _385.y * 0.07739938050508499f;
          float _428 = _385.z * 0.07739938050508499f;
          float _429 = _385.x + 0.054999999701976776f;
          float _430 = _385.y + 0.054999999701976776f;
          float _431 = _385.z + 0.054999999701976776f;
          float _432 = _429 * 0.9478673338890076f;
          float _433 = _430 * 0.9478673338890076f;
          float _434 = _431 * 0.9478673338890076f;
          float _435 = abs(_432);
          float _436 = abs(_433);
          float _437 = abs(_434);
          float _438 = log2(_435);
          float _439 = log2(_436);
          float _440 = log2(_437);
          float _441 = _438 * 2.4000000953674316f;
          float _442 = _439 * 2.4000000953674316f;
          float _443 = _440 * 2.4000000953674316f;
          float _444 = exp2(_441);
          float _445 = exp2(_442);
          float _446 = exp2(_443);
          float _447 = select(_423, _426, _444);
          float _448 = select(_424, _427, _445);
          float _449 = select(_425, _428, _446);
          _451 = _447;
          _452 = _448;
          _453 = _449;
        }
      } else {
        _451 = _385.x;
        _452 = _385.y;
        _453 = _385.z;
      }
      float _454 = _451 / _311;
      float _455 = _452 / _311;
      float _456 = _453 / _311;
      _458 = _454;
      _459 = _455;
      _460 = _456;
    } else {
      _458 = _269;
      _459 = _270;
      _460 = _271;
    }
    float _463 = (COM_352[0].InputLutSettings_008) * _458;
    float _464 = (COM_352[0].InputLutSettings_008) * _459;
    float _465 = (COM_352[0].InputLutSettings_008) * _460;
    bool _468 = ((uint)COM_480 > (uint)1);
    if (_468) {
      bool _472 = ((COM_352[1].InputLutSettings_000) > 0.0f);
      if (_472) {
        int _476 = (COM_352[1].InputLutSettings_012) & 15;
        int _477 = (uint)((int)(COM_352[1].InputLutSettings_012)) >> 4;
        int _478 = _477 & 15;
        bool _479 = ((uint)_476 < (uint)2);
        if (_479) {
          float _481 = max(_269, _270);
          float _482 = max(_481, _271);
          float _483 = max(_482, 9.999999974752427e-07f);
          float _484 = _483 * 1.9047620296478271f;
          float _485 = 5.809524059295654f - _484;
          float _486 = _485 * _483;
          float _487 = _486 + -0.42976200580596924f;
          float _488 = _487 * 0.25f;
          float _489 = 1.0f - _483;
          float _490 = abs(_489);
          bool _491 = (_490 < 0.5249999761581421f);
          float _492 = saturate(_483);
          float _493 = select(_491, _488, _492);
          float _494 = _493 / _483;
          float _495 = _494 * _269;
          float _496 = _494 * _270;
          float _497 = _494 * _271;
          _499 = _495;
          _500 = _496;
          _501 = _497;
          _502 = _494;
        } else {
          _499 = _269;
          _500 = _270;
          _501 = _271;
          _502 = 1.0f;
        }
        bool _503 = (_476 == 0);
        if (!_503) {
          bool _505 = (_476 == 1);
          if (!_505) {
            bool _507 = (_476 == 2);
            if (_507) {
              bool _509 = (_499 > 0.010591000318527222f);
              bool _510 = (_500 > 0.010591000318527222f);
              bool _511 = (_501 > 0.010591000318527222f);
              float _512 = _499 * 5.555555820465088f;
              float _513 = _500 * 5.555555820465088f;
              float _514 = _501 * 5.555555820465088f;
              float _515 = _512 + 0.052271999418735504f;
              float _516 = _513 + 0.052271999418735504f;
              float _517 = _514 + 0.052271999418735504f;
              float _518 = log2(_515);
              float _519 = log2(_516);
              float _520 = log2(_517);
              float _521 = _518 * 0.07441160827875137f;
              float _522 = _519 * 0.07441160827875137f;
              float _523 = _520 * 0.07441160827875137f;
              float _524 = _521 + 0.3855369985103607f;
              float _525 = _522 + 0.3855369985103607f;
              float _526 = _523 + 0.3855369985103607f;
              float _527 = _499 * 5.367654800415039f;
              float _528 = _500 * 5.367654800415039f;
              float _529 = _501 * 5.367654800415039f;
              float _530 = _527 + 0.09280899912118912f;
              float _531 = _528 + 0.09280899912118912f;
              float _532 = _529 + 0.09280899912118912f;
              float _533 = select(_509, _524, _530);
              float _534 = select(_510, _525, _531);
              float _535 = select(_511, _526, _532);
              _565 = _533;
              _566 = _534;
              _567 = _535;
            } else {
              _565 = _499;
              _566 = _500;
              _567 = _501;
            }
          } else {
            bool _537 = (_499 <= 0.0031308000907301903f);
            bool _538 = (_500 <= 0.0031308000907301903f);
            bool _539 = (_501 <= 0.0031308000907301903f);
            float _540 = _499 * 12.920000076293945f;
            float _541 = _500 * 12.920000076293945f;
            float _542 = _501 * 12.920000076293945f;
            float _543 = abs(_499);
            float _544 = abs(_500);
            float _545 = abs(_501);
            float _546 = log2(_543);
            float _547 = log2(_544);
            float _548 = log2(_545);
            float _549 = _546 * 0.4166666567325592f;
            float _550 = _547 * 0.4166666567325592f;
            float _551 = _548 * 0.4166666567325592f;
            float _552 = exp2(_549);
            float _553 = exp2(_550);
            float _554 = exp2(_551);
            float _555 = _552 * 1.0549999475479126f;
            float _556 = _553 * 1.0549999475479126f;
            float _557 = _554 * 1.0549999475479126f;
            float _558 = _555 + -0.054999999701976776f;
            float _559 = _556 + -0.054999999701976776f;
            float _560 = _557 + -0.054999999701976776f;
            float _561 = select(_537, _540, _558);
            float _562 = select(_538, _541, _559);
            float _563 = select(_539, _542, _560);
            _565 = _561;
            _566 = _562;
            _567 = _563;
          }
        } else {
          _565 = _499;
          _566 = _500;
          _567 = _501;
        }
        float _568 = (COM_352[1].InputLutSettings_000) * _565;
        float _569 = (COM_352[1].InputLutSettings_000) * _566;
        float _570 = (COM_352[1].InputLutSettings_000) * _567;
        float _572 = _568 + (COM_352[1].InputLutSettings_004);
        float _573 = _569 + (COM_352[1].InputLutSettings_004);
        float _574 = _570 + (COM_352[1].InputLutSettings_004);
        float4 _576 = t0[1u].SampleLevel(s0, float3(_572, _573, _574), 0.0f);
        bool _580 = (_478 == 0);
        if (!_580) {
          bool _582 = (_478 == 1);
          if (!_582) {
            bool _584 = (_478 == 2);
            if (_584) {
              bool _586 = (_576.x > 0.1496579945087433f);
              bool _587 = (_576.y > 0.1496579945087433f);
              bool _588 = (_576.z > 0.1496579945087433f);
              float _589 = _576.x + -0.3855369985103607f;
              float _590 = _576.y + -0.3855369985103607f;
              float _591 = _576.z + -0.3855369985103607f;
              float _592 = _589 * 13.438764572143555f;
              float _593 = _590 * 13.438764572143555f;
              float _594 = _591 * 13.438764572143555f;
              float _595 = exp2(_592);
              float _596 = exp2(_593);
              float _597 = exp2(_594);
              float _598 = _595 + -2.0f;
              float _599 = _596 + -2.0f;
              float _600 = _597 + -2.0f;
              float _601 = _598 * 0.17999999225139618f;
              float _602 = _599 * 0.17999999225139618f;
              float _603 = _600 * 0.17999999225139618f;
              float _604 = _576.x + -0.09280899912118912f;
              float _605 = _576.y + -0.09280899912118912f;
              float _606 = _576.z + -0.09280899912118912f;
              float _607 = _604 * 0.1863010972738266f;
              float _608 = _605 * 0.1863010972738266f;
              float _609 = _606 * 0.1863010972738266f;
              float _610 = select(_586, _601, _607);
              float _611 = select(_587, _602, _608);
              float _612 = select(_588, _603, _609);
              _642 = _610;
              _643 = _611;
              _644 = _612;
            } else {
              _642 = _576.x;
              _643 = _576.y;
              _644 = _576.z;
            }
          } else {
            bool _614 = (_576.x <= 0.040449999272823334f);
            bool _615 = (_576.y <= 0.040449999272823334f);
            bool _616 = (_576.z <= 0.040449999272823334f);
            float _617 = _576.x * 0.07739938050508499f;
            float _618 = _576.y * 0.07739938050508499f;
            float _619 = _576.z * 0.07739938050508499f;
            float _620 = _576.x + 0.054999999701976776f;
            float _621 = _576.y + 0.054999999701976776f;
            float _622 = _576.z + 0.054999999701976776f;
            float _623 = _620 * 0.9478673338890076f;
            float _624 = _621 * 0.9478673338890076f;
            float _625 = _622 * 0.9478673338890076f;
            float _626 = abs(_623);
            float _627 = abs(_624);
            float _628 = abs(_625);
            float _629 = log2(_626);
            float _630 = log2(_627);
            float _631 = log2(_628);
            float _632 = _629 * 2.4000000953674316f;
            float _633 = _630 * 2.4000000953674316f;
            float _634 = _631 * 2.4000000953674316f;
            float _635 = exp2(_632);
            float _636 = exp2(_633);
            float _637 = exp2(_634);
            float _638 = select(_614, _617, _635);
            float _639 = select(_615, _618, _636);
            float _640 = select(_616, _619, _637);
            _642 = _638;
            _643 = _639;
            _644 = _640;
          }
        } else {
          _642 = _576.x;
          _643 = _576.y;
          _644 = _576.z;
        }
        float _645 = _642 / _502;
        float _646 = _643 / _502;
        float _647 = _644 / _502;
        _649 = _645;
        _650 = _646;
        _651 = _647;
      } else {
        _649 = _269;
        _650 = _270;
        _651 = _271;
      }
      float _654 = (COM_352[1].InputLutSettings_008) * _649;
      float _655 = (COM_352[1].InputLutSettings_008) * _650;
      float _656 = (COM_352[1].InputLutSettings_008) * _651;
      float _657 = _654 + _463;
      float _658 = _655 + _464;
      float _659 = _656 + _465;
      _661 = _657;
      _662 = _658;
      _663 = _659;
    } else {
      _661 = _463;
      _662 = _464;
      _663 = _465;
    }
    bool _666 = ((uint)COM_480 > (uint)2);
    if (_666) {
      bool _670 = ((COM_352[2].InputLutSettings_000) > 0.0f);
      if (_670) {
        int _674 = (COM_352[2].InputLutSettings_012) & 15;
        int _675 = (uint)((int)(COM_352[2].InputLutSettings_012)) >> 4;
        int _676 = _675 & 15;
        bool _677 = ((uint)_674 < (uint)2);
        if (_677) {
          float _679 = max(_269, _270);
          float _680 = max(_679, _271);
          float _681 = max(_680, 9.999999974752427e-07f);
          float _682 = _681 * 1.9047620296478271f;
          float _683 = 5.809524059295654f - _682;
          float _684 = _683 * _681;
          float _685 = _684 + -0.42976200580596924f;
          float _686 = _685 * 0.25f;
          float _687 = 1.0f - _681;
          float _688 = abs(_687);
          bool _689 = (_688 < 0.5249999761581421f);
          float _690 = saturate(_681);
          float _691 = select(_689, _686, _690);
          float _692 = _691 / _681;
          float _693 = _692 * _269;
          float _694 = _692 * _270;
          float _695 = _692 * _271;
          _697 = _693;
          _698 = _694;
          _699 = _695;
          _700 = _692;
        } else {
          _697 = _269;
          _698 = _270;
          _699 = _271;
          _700 = 1.0f;
        }
        bool _701 = (_674 == 0);
        if (!_701) {
          bool _703 = (_674 == 1);
          if (!_703) {
            bool _705 = (_674 == 2);
            if (_705) {
              bool _707 = (_697 > 0.010591000318527222f);
              bool _708 = (_698 > 0.010591000318527222f);
              bool _709 = (_699 > 0.010591000318527222f);
              float _710 = _697 * 5.555555820465088f;
              float _711 = _698 * 5.555555820465088f;
              float _712 = _699 * 5.555555820465088f;
              float _713 = _710 + 0.052271999418735504f;
              float _714 = _711 + 0.052271999418735504f;
              float _715 = _712 + 0.052271999418735504f;
              float _716 = log2(_713);
              float _717 = log2(_714);
              float _718 = log2(_715);
              float _719 = _716 * 0.07441160827875137f;
              float _720 = _717 * 0.07441160827875137f;
              float _721 = _718 * 0.07441160827875137f;
              float _722 = _719 + 0.3855369985103607f;
              float _723 = _720 + 0.3855369985103607f;
              float _724 = _721 + 0.3855369985103607f;
              float _725 = _697 * 5.367654800415039f;
              float _726 = _698 * 5.367654800415039f;
              float _727 = _699 * 5.367654800415039f;
              float _728 = _725 + 0.09280899912118912f;
              float _729 = _726 + 0.09280899912118912f;
              float _730 = _727 + 0.09280899912118912f;
              float _731 = select(_707, _722, _728);
              float _732 = select(_708, _723, _729);
              float _733 = select(_709, _724, _730);
              _763 = _731;
              _764 = _732;
              _765 = _733;
            } else {
              _763 = _697;
              _764 = _698;
              _765 = _699;
            }
          } else {
            bool _735 = (_697 <= 0.0031308000907301903f);
            bool _736 = (_698 <= 0.0031308000907301903f);
            bool _737 = (_699 <= 0.0031308000907301903f);
            float _738 = _697 * 12.920000076293945f;
            float _739 = _698 * 12.920000076293945f;
            float _740 = _699 * 12.920000076293945f;
            float _741 = abs(_697);
            float _742 = abs(_698);
            float _743 = abs(_699);
            float _744 = log2(_741);
            float _745 = log2(_742);
            float _746 = log2(_743);
            float _747 = _744 * 0.4166666567325592f;
            float _748 = _745 * 0.4166666567325592f;
            float _749 = _746 * 0.4166666567325592f;
            float _750 = exp2(_747);
            float _751 = exp2(_748);
            float _752 = exp2(_749);
            float _753 = _750 * 1.0549999475479126f;
            float _754 = _751 * 1.0549999475479126f;
            float _755 = _752 * 1.0549999475479126f;
            float _756 = _753 + -0.054999999701976776f;
            float _757 = _754 + -0.054999999701976776f;
            float _758 = _755 + -0.054999999701976776f;
            float _759 = select(_735, _738, _756);
            float _760 = select(_736, _739, _757);
            float _761 = select(_737, _740, _758);
            _763 = _759;
            _764 = _760;
            _765 = _761;
          }
        } else {
          _763 = _697;
          _764 = _698;
          _765 = _699;
        }
        float _766 = (COM_352[2].InputLutSettings_000) * _763;
        float _767 = (COM_352[2].InputLutSettings_000) * _764;
        float _768 = (COM_352[2].InputLutSettings_000) * _765;
        float _770 = _766 + (COM_352[2].InputLutSettings_004);
        float _771 = _767 + (COM_352[2].InputLutSettings_004);
        float _772 = _768 + (COM_352[2].InputLutSettings_004);
        float4 _774 = t0[2u].SampleLevel(s0, float3(_770, _771, _772), 0.0f);
        bool _778 = (_676 == 0);
        if (!_778) {
          bool _780 = (_676 == 1);
          if (!_780) {
            bool _782 = (_676 == 2);
            if (_782) {
              bool _784 = (_774.x > 0.1496579945087433f);
              bool _785 = (_774.y > 0.1496579945087433f);
              bool _786 = (_774.z > 0.1496579945087433f);
              float _787 = _774.x + -0.3855369985103607f;
              float _788 = _774.y + -0.3855369985103607f;
              float _789 = _774.z + -0.3855369985103607f;
              float _790 = _787 * 13.438764572143555f;
              float _791 = _788 * 13.438764572143555f;
              float _792 = _789 * 13.438764572143555f;
              float _793 = exp2(_790);
              float _794 = exp2(_791);
              float _795 = exp2(_792);
              float _796 = _793 + -2.0f;
              float _797 = _794 + -2.0f;
              float _798 = _795 + -2.0f;
              float _799 = _796 * 0.17999999225139618f;
              float _800 = _797 * 0.17999999225139618f;
              float _801 = _798 * 0.17999999225139618f;
              float _802 = _774.x + -0.09280899912118912f;
              float _803 = _774.y + -0.09280899912118912f;
              float _804 = _774.z + -0.09280899912118912f;
              float _805 = _802 * 0.1863010972738266f;
              float _806 = _803 * 0.1863010972738266f;
              float _807 = _804 * 0.1863010972738266f;
              float _808 = select(_784, _799, _805);
              float _809 = select(_785, _800, _806);
              float _810 = select(_786, _801, _807);
              _840 = _808;
              _841 = _809;
              _842 = _810;
            } else {
              _840 = _774.x;
              _841 = _774.y;
              _842 = _774.z;
            }
          } else {
            bool _812 = (_774.x <= 0.040449999272823334f);
            bool _813 = (_774.y <= 0.040449999272823334f);
            bool _814 = (_774.z <= 0.040449999272823334f);
            float _815 = _774.x * 0.07739938050508499f;
            float _816 = _774.y * 0.07739938050508499f;
            float _817 = _774.z * 0.07739938050508499f;
            float _818 = _774.x + 0.054999999701976776f;
            float _819 = _774.y + 0.054999999701976776f;
            float _820 = _774.z + 0.054999999701976776f;
            float _821 = _818 * 0.9478673338890076f;
            float _822 = _819 * 0.9478673338890076f;
            float _823 = _820 * 0.9478673338890076f;
            float _824 = abs(_821);
            float _825 = abs(_822);
            float _826 = abs(_823);
            float _827 = log2(_824);
            float _828 = log2(_825);
            float _829 = log2(_826);
            float _830 = _827 * 2.4000000953674316f;
            float _831 = _828 * 2.4000000953674316f;
            float _832 = _829 * 2.4000000953674316f;
            float _833 = exp2(_830);
            float _834 = exp2(_831);
            float _835 = exp2(_832);
            float _836 = select(_812, _815, _833);
            float _837 = select(_813, _816, _834);
            float _838 = select(_814, _817, _835);
            _840 = _836;
            _841 = _837;
            _842 = _838;
          }
        } else {
          _840 = _774.x;
          _841 = _774.y;
          _842 = _774.z;
        }
        float _843 = _840 / _700;
        float _844 = _841 / _700;
        float _845 = _842 / _700;
        _847 = _843;
        _848 = _844;
        _849 = _845;
      } else {
        _847 = _269;
        _848 = _270;
        _849 = _271;
      }
      float _852 = (COM_352[2].InputLutSettings_008) * _847;
      float _853 = (COM_352[2].InputLutSettings_008) * _848;
      float _854 = (COM_352[2].InputLutSettings_008) * _849;
      float _855 = _852 + _661;
      float _856 = _853 + _662;
      float _857 = _854 + _663;
      _859 = _855;
      _860 = _856;
      _861 = _857;
    } else {
      _859 = _661;
      _860 = _662;
      _861 = _663;
    }
    bool _864 = ((uint)COM_480 > (uint)3);
    if (_864) {
      bool _868 = ((COM_352[3].InputLutSettings_000) > 0.0f);
      if (_868) {
        int _872 = (COM_352[3].InputLutSettings_012) & 15;
        int _873 = (uint)((int)(COM_352[3].InputLutSettings_012)) >> 4;
        int _874 = _873 & 15;
        bool _875 = ((uint)_872 < (uint)2);
        if (_875) {
          float _877 = max(_269, _270);
          float _878 = max(_877, _271);
          float _879 = max(_878, 9.999999974752427e-07f);
          float _880 = _879 * 1.9047620296478271f;
          float _881 = 5.809524059295654f - _880;
          float _882 = _881 * _879;
          float _883 = _882 + -0.42976200580596924f;
          float _884 = _883 * 0.25f;
          float _885 = 1.0f - _879;
          float _886 = abs(_885);
          bool _887 = (_886 < 0.5249999761581421f);
          float _888 = saturate(_879);
          float _889 = select(_887, _884, _888);
          float _890 = _889 / _879;
          float _891 = _890 * _269;
          float _892 = _890 * _270;
          float _893 = _890 * _271;
          _895 = _891;
          _896 = _892;
          _897 = _893;
          _898 = _890;
        } else {
          _895 = _269;
          _896 = _270;
          _897 = _271;
          _898 = 1.0f;
        }
        bool _899 = (_872 == 0);
        if (!_899) {
          bool _901 = (_872 == 1);
          if (!_901) {
            bool _903 = (_872 == 2);
            if (_903) {
              bool _905 = (_895 > 0.010591000318527222f);
              bool _906 = (_896 > 0.010591000318527222f);
              bool _907 = (_897 > 0.010591000318527222f);
              float _908 = _895 * 5.555555820465088f;
              float _909 = _896 * 5.555555820465088f;
              float _910 = _897 * 5.555555820465088f;
              float _911 = _908 + 0.052271999418735504f;
              float _912 = _909 + 0.052271999418735504f;
              float _913 = _910 + 0.052271999418735504f;
              float _914 = log2(_911);
              float _915 = log2(_912);
              float _916 = log2(_913);
              float _917 = _914 * 0.07441160827875137f;
              float _918 = _915 * 0.07441160827875137f;
              float _919 = _916 * 0.07441160827875137f;
              float _920 = _917 + 0.3855369985103607f;
              float _921 = _918 + 0.3855369985103607f;
              float _922 = _919 + 0.3855369985103607f;
              float _923 = _895 * 5.367654800415039f;
              float _924 = _896 * 5.367654800415039f;
              float _925 = _897 * 5.367654800415039f;
              float _926 = _923 + 0.09280899912118912f;
              float _927 = _924 + 0.09280899912118912f;
              float _928 = _925 + 0.09280899912118912f;
              float _929 = select(_905, _920, _926);
              float _930 = select(_906, _921, _927);
              float _931 = select(_907, _922, _928);
              _961 = _929;
              _962 = _930;
              _963 = _931;
            } else {
              _961 = _895;
              _962 = _896;
              _963 = _897;
            }
          } else {
            bool _933 = (_895 <= 0.0031308000907301903f);
            bool _934 = (_896 <= 0.0031308000907301903f);
            bool _935 = (_897 <= 0.0031308000907301903f);
            float _936 = _895 * 12.920000076293945f;
            float _937 = _896 * 12.920000076293945f;
            float _938 = _897 * 12.920000076293945f;
            float _939 = abs(_895);
            float _940 = abs(_896);
            float _941 = abs(_897);
            float _942 = log2(_939);
            float _943 = log2(_940);
            float _944 = log2(_941);
            float _945 = _942 * 0.4166666567325592f;
            float _946 = _943 * 0.4166666567325592f;
            float _947 = _944 * 0.4166666567325592f;
            float _948 = exp2(_945);
            float _949 = exp2(_946);
            float _950 = exp2(_947);
            float _951 = _948 * 1.0549999475479126f;
            float _952 = _949 * 1.0549999475479126f;
            float _953 = _950 * 1.0549999475479126f;
            float _954 = _951 + -0.054999999701976776f;
            float _955 = _952 + -0.054999999701976776f;
            float _956 = _953 + -0.054999999701976776f;
            float _957 = select(_933, _936, _954);
            float _958 = select(_934, _937, _955);
            float _959 = select(_935, _938, _956);
            _961 = _957;
            _962 = _958;
            _963 = _959;
          }
        } else {
          _961 = _895;
          _962 = _896;
          _963 = _897;
        }
        float _964 = (COM_352[3].InputLutSettings_000) * _961;
        float _965 = (COM_352[3].InputLutSettings_000) * _962;
        float _966 = (COM_352[3].InputLutSettings_000) * _963;
        float _968 = _964 + (COM_352[3].InputLutSettings_004);
        float _969 = _965 + (COM_352[3].InputLutSettings_004);
        float _970 = _966 + (COM_352[3].InputLutSettings_004);
        float4 _972 = t0[3u].SampleLevel(s0, float3(_968, _969, _970), 0.0f);
        bool _976 = (_874 == 0);
        if (!_976) {
          bool _978 = (_874 == 1);
          if (!_978) {
            bool _980 = (_874 == 2);
            if (_980) {
              bool _982 = (_972.x > 0.1496579945087433f);
              bool _983 = (_972.y > 0.1496579945087433f);
              bool _984 = (_972.z > 0.1496579945087433f);
              float _985 = _972.x + -0.3855369985103607f;
              float _986 = _972.y + -0.3855369985103607f;
              float _987 = _972.z + -0.3855369985103607f;
              float _988 = _985 * 13.438764572143555f;
              float _989 = _986 * 13.438764572143555f;
              float _990 = _987 * 13.438764572143555f;
              float _991 = exp2(_988);
              float _992 = exp2(_989);
              float _993 = exp2(_990);
              float _994 = _991 + -2.0f;
              float _995 = _992 + -2.0f;
              float _996 = _993 + -2.0f;
              float _997 = _994 * 0.17999999225139618f;
              float _998 = _995 * 0.17999999225139618f;
              float _999 = _996 * 0.17999999225139618f;
              float _1000 = _972.x + -0.09280899912118912f;
              float _1001 = _972.y + -0.09280899912118912f;
              float _1002 = _972.z + -0.09280899912118912f;
              float _1003 = _1000 * 0.1863010972738266f;
              float _1004 = _1001 * 0.1863010972738266f;
              float _1005 = _1002 * 0.1863010972738266f;
              float _1006 = select(_982, _997, _1003);
              float _1007 = select(_983, _998, _1004);
              float _1008 = select(_984, _999, _1005);
              _1038 = _1006;
              _1039 = _1007;
              _1040 = _1008;
            } else {
              _1038 = _972.x;
              _1039 = _972.y;
              _1040 = _972.z;
            }
          } else {
            bool _1010 = (_972.x <= 0.040449999272823334f);
            bool _1011 = (_972.y <= 0.040449999272823334f);
            bool _1012 = (_972.z <= 0.040449999272823334f);
            float _1013 = _972.x * 0.07739938050508499f;
            float _1014 = _972.y * 0.07739938050508499f;
            float _1015 = _972.z * 0.07739938050508499f;
            float _1016 = _972.x + 0.054999999701976776f;
            float _1017 = _972.y + 0.054999999701976776f;
            float _1018 = _972.z + 0.054999999701976776f;
            float _1019 = _1016 * 0.9478673338890076f;
            float _1020 = _1017 * 0.9478673338890076f;
            float _1021 = _1018 * 0.9478673338890076f;
            float _1022 = abs(_1019);
            float _1023 = abs(_1020);
            float _1024 = abs(_1021);
            float _1025 = log2(_1022);
            float _1026 = log2(_1023);
            float _1027 = log2(_1024);
            float _1028 = _1025 * 2.4000000953674316f;
            float _1029 = _1026 * 2.4000000953674316f;
            float _1030 = _1027 * 2.4000000953674316f;
            float _1031 = exp2(_1028);
            float _1032 = exp2(_1029);
            float _1033 = exp2(_1030);
            float _1034 = select(_1010, _1013, _1031);
            float _1035 = select(_1011, _1014, _1032);
            float _1036 = select(_1012, _1015, _1033);
            _1038 = _1034;
            _1039 = _1035;
            _1040 = _1036;
          }
        } else {
          _1038 = _972.x;
          _1039 = _972.y;
          _1040 = _972.z;
        }
        float _1041 = _1038 / _898;
        float _1042 = _1039 / _898;
        float _1043 = _1040 / _898;
        _1045 = _1041;
        _1046 = _1042;
        _1047 = _1043;
      } else {
        _1045 = _269;
        _1046 = _270;
        _1047 = _271;
      }
      float _1050 = (COM_352[3].InputLutSettings_008) * _1045;
      float _1051 = (COM_352[3].InputLutSettings_008) * _1046;
      float _1052 = (COM_352[3].InputLutSettings_008) * _1047;
      float _1053 = _1050 + _859;
      float _1054 = _1051 + _860;
      float _1055 = _1052 + _861;
      _1057 = _1053;
      _1058 = _1054;
      _1059 = _1055;
    } else {
      _1057 = _859;
      _1058 = _860;
      _1059 = _861;
    }
    bool _1062 = ((uint)COM_480 > (uint)4);
    if (_1062) {
      bool _1066 = ((COM_352[4].InputLutSettings_000) > 0.0f);
      if (_1066) {
        int _1070 = (COM_352[4].InputLutSettings_012) & 15;
        int _1071 = (uint)((int)(COM_352[4].InputLutSettings_012)) >> 4;
        int _1072 = _1071 & 15;
        bool _1073 = ((uint)_1070 < (uint)2);
        if (_1073) {
          float _1075 = max(_269, _270);
          float _1076 = max(_1075, _271);
          float _1077 = max(_1076, 9.999999974752427e-07f);
          float _1078 = _1077 * 1.9047620296478271f;
          float _1079 = 5.809524059295654f - _1078;
          float _1080 = _1079 * _1077;
          float _1081 = _1080 + -0.42976200580596924f;
          float _1082 = _1081 * 0.25f;
          float _1083 = 1.0f - _1077;
          float _1084 = abs(_1083);
          bool _1085 = (_1084 < 0.5249999761581421f);
          float _1086 = saturate(_1077);
          float _1087 = select(_1085, _1082, _1086);
          float _1088 = _1087 / _1077;
          float _1089 = _1088 * _269;
          float _1090 = _1088 * _270;
          float _1091 = _1088 * _271;
          _1093 = _1089;
          _1094 = _1090;
          _1095 = _1091;
          _1096 = _1088;
        } else {
          _1093 = _269;
          _1094 = _270;
          _1095 = _271;
          _1096 = 1.0f;
        }
        bool _1097 = (_1070 == 0);
        if (!_1097) {
          bool _1099 = (_1070 == 1);
          if (!_1099) {
            bool _1101 = (_1070 == 2);
            if (_1101) {
              bool _1103 = (_1093 > 0.010591000318527222f);
              bool _1104 = (_1094 > 0.010591000318527222f);
              bool _1105 = (_1095 > 0.010591000318527222f);
              float _1106 = _1093 * 5.555555820465088f;
              float _1107 = _1094 * 5.555555820465088f;
              float _1108 = _1095 * 5.555555820465088f;
              float _1109 = _1106 + 0.052271999418735504f;
              float _1110 = _1107 + 0.052271999418735504f;
              float _1111 = _1108 + 0.052271999418735504f;
              float _1112 = log2(_1109);
              float _1113 = log2(_1110);
              float _1114 = log2(_1111);
              float _1115 = _1112 * 0.07441160827875137f;
              float _1116 = _1113 * 0.07441160827875137f;
              float _1117 = _1114 * 0.07441160827875137f;
              float _1118 = _1115 + 0.3855369985103607f;
              float _1119 = _1116 + 0.3855369985103607f;
              float _1120 = _1117 + 0.3855369985103607f;
              float _1121 = _1093 * 5.367654800415039f;
              float _1122 = _1094 * 5.367654800415039f;
              float _1123 = _1095 * 5.367654800415039f;
              float _1124 = _1121 + 0.09280899912118912f;
              float _1125 = _1122 + 0.09280899912118912f;
              float _1126 = _1123 + 0.09280899912118912f;
              float _1127 = select(_1103, _1118, _1124);
              float _1128 = select(_1104, _1119, _1125);
              float _1129 = select(_1105, _1120, _1126);
              _1159 = _1127;
              _1160 = _1128;
              _1161 = _1129;
            } else {
              _1159 = _1093;
              _1160 = _1094;
              _1161 = _1095;
            }
          } else {
            bool _1131 = (_1093 <= 0.0031308000907301903f);
            bool _1132 = (_1094 <= 0.0031308000907301903f);
            bool _1133 = (_1095 <= 0.0031308000907301903f);
            float _1134 = _1093 * 12.920000076293945f;
            float _1135 = _1094 * 12.920000076293945f;
            float _1136 = _1095 * 12.920000076293945f;
            float _1137 = abs(_1093);
            float _1138 = abs(_1094);
            float _1139 = abs(_1095);
            float _1140 = log2(_1137);
            float _1141 = log2(_1138);
            float _1142 = log2(_1139);
            float _1143 = _1140 * 0.4166666567325592f;
            float _1144 = _1141 * 0.4166666567325592f;
            float _1145 = _1142 * 0.4166666567325592f;
            float _1146 = exp2(_1143);
            float _1147 = exp2(_1144);
            float _1148 = exp2(_1145);
            float _1149 = _1146 * 1.0549999475479126f;
            float _1150 = _1147 * 1.0549999475479126f;
            float _1151 = _1148 * 1.0549999475479126f;
            float _1152 = _1149 + -0.054999999701976776f;
            float _1153 = _1150 + -0.054999999701976776f;
            float _1154 = _1151 + -0.054999999701976776f;
            float _1155 = select(_1131, _1134, _1152);
            float _1156 = select(_1132, _1135, _1153);
            float _1157 = select(_1133, _1136, _1154);
            _1159 = _1155;
            _1160 = _1156;
            _1161 = _1157;
          }
        } else {
          _1159 = _1093;
          _1160 = _1094;
          _1161 = _1095;
        }
        float _1162 = (COM_352[4].InputLutSettings_000) * _1159;
        float _1163 = (COM_352[4].InputLutSettings_000) * _1160;
        float _1164 = (COM_352[4].InputLutSettings_000) * _1161;
        float _1166 = _1162 + (COM_352[4].InputLutSettings_004);
        float _1167 = _1163 + (COM_352[4].InputLutSettings_004);
        float _1168 = _1164 + (COM_352[4].InputLutSettings_004);
        float4 _1170 = t0[4u].SampleLevel(s0, float3(_1166, _1167, _1168), 0.0f);
        bool _1174 = (_1072 == 0);
        if (!_1174) {
          bool _1176 = (_1072 == 1);
          if (!_1176) {
            bool _1178 = (_1072 == 2);
            if (_1178) {
              bool _1180 = (_1170.x > 0.1496579945087433f);
              bool _1181 = (_1170.y > 0.1496579945087433f);
              bool _1182 = (_1170.z > 0.1496579945087433f);
              float _1183 = _1170.x + -0.3855369985103607f;
              float _1184 = _1170.y + -0.3855369985103607f;
              float _1185 = _1170.z + -0.3855369985103607f;
              float _1186 = _1183 * 13.438764572143555f;
              float _1187 = _1184 * 13.438764572143555f;
              float _1188 = _1185 * 13.438764572143555f;
              float _1189 = exp2(_1186);
              float _1190 = exp2(_1187);
              float _1191 = exp2(_1188);
              float _1192 = _1189 + -2.0f;
              float _1193 = _1190 + -2.0f;
              float _1194 = _1191 + -2.0f;
              float _1195 = _1192 * 0.17999999225139618f;
              float _1196 = _1193 * 0.17999999225139618f;
              float _1197 = _1194 * 0.17999999225139618f;
              float _1198 = _1170.x + -0.09280899912118912f;
              float _1199 = _1170.y + -0.09280899912118912f;
              float _1200 = _1170.z + -0.09280899912118912f;
              float _1201 = _1198 * 0.1863010972738266f;
              float _1202 = _1199 * 0.1863010972738266f;
              float _1203 = _1200 * 0.1863010972738266f;
              float _1204 = select(_1180, _1195, _1201);
              float _1205 = select(_1181, _1196, _1202);
              float _1206 = select(_1182, _1197, _1203);
              _1236 = _1204;
              _1237 = _1205;
              _1238 = _1206;
            } else {
              _1236 = _1170.x;
              _1237 = _1170.y;
              _1238 = _1170.z;
            }
          } else {
            bool _1208 = (_1170.x <= 0.040449999272823334f);
            bool _1209 = (_1170.y <= 0.040449999272823334f);
            bool _1210 = (_1170.z <= 0.040449999272823334f);
            float _1211 = _1170.x * 0.07739938050508499f;
            float _1212 = _1170.y * 0.07739938050508499f;
            float _1213 = _1170.z * 0.07739938050508499f;
            float _1214 = _1170.x + 0.054999999701976776f;
            float _1215 = _1170.y + 0.054999999701976776f;
            float _1216 = _1170.z + 0.054999999701976776f;
            float _1217 = _1214 * 0.9478673338890076f;
            float _1218 = _1215 * 0.9478673338890076f;
            float _1219 = _1216 * 0.9478673338890076f;
            float _1220 = abs(_1217);
            float _1221 = abs(_1218);
            float _1222 = abs(_1219);
            float _1223 = log2(_1220);
            float _1224 = log2(_1221);
            float _1225 = log2(_1222);
            float _1226 = _1223 * 2.4000000953674316f;
            float _1227 = _1224 * 2.4000000953674316f;
            float _1228 = _1225 * 2.4000000953674316f;
            float _1229 = exp2(_1226);
            float _1230 = exp2(_1227);
            float _1231 = exp2(_1228);
            float _1232 = select(_1208, _1211, _1229);
            float _1233 = select(_1209, _1212, _1230);
            float _1234 = select(_1210, _1213, _1231);
            _1236 = _1232;
            _1237 = _1233;
            _1238 = _1234;
          }
        } else {
          _1236 = _1170.x;
          _1237 = _1170.y;
          _1238 = _1170.z;
        }
        float _1239 = _1236 / _1096;
        float _1240 = _1237 / _1096;
        float _1241 = _1238 / _1096;
        _1243 = _1239;
        _1244 = _1240;
        _1245 = _1241;
      } else {
        _1243 = _269;
        _1244 = _270;
        _1245 = _271;
      }
      float _1248 = (COM_352[4].InputLutSettings_008) * _1243;
      float _1249 = (COM_352[4].InputLutSettings_008) * _1244;
      float _1250 = (COM_352[4].InputLutSettings_008) * _1245;
      float _1251 = _1248 + _1057;
      float _1252 = _1249 + _1058;
      float _1253 = _1250 + _1059;
      _1255 = _1251;
      _1256 = _1252;
      _1257 = _1253;
    } else {
      _1255 = _1057;
      _1256 = _1058;
      _1257 = _1059;
    }
    bool _1260 = ((uint)COM_480 > (uint)5);
    if (_1260) {
      bool _1264 = ((COM_352[5].InputLutSettings_000) > 0.0f);
      if (_1264) {
        int _1268 = (COM_352[5].InputLutSettings_012) & 15;
        int _1269 = (uint)((int)(COM_352[5].InputLutSettings_012)) >> 4;
        int _1270 = _1269 & 15;
        bool _1271 = ((uint)_1268 < (uint)2);
        if (_1271) {
          float _1273 = max(_269, _270);
          float _1274 = max(_1273, _271);
          float _1275 = max(_1274, 9.999999974752427e-07f);
          float _1276 = _1275 * 1.9047620296478271f;
          float _1277 = 5.809524059295654f - _1276;
          float _1278 = _1277 * _1275;
          float _1279 = _1278 + -0.42976200580596924f;
          float _1280 = _1279 * 0.25f;
          float _1281 = 1.0f - _1275;
          float _1282 = abs(_1281);
          bool _1283 = (_1282 < 0.5249999761581421f);
          float _1284 = saturate(_1275);
          float _1285 = select(_1283, _1280, _1284);
          float _1286 = _1285 / _1275;
          float _1287 = _1286 * _269;
          float _1288 = _1286 * _270;
          float _1289 = _1286 * _271;
          _1291 = _1287;
          _1292 = _1288;
          _1293 = _1289;
          _1294 = _1286;
        } else {
          _1291 = _269;
          _1292 = _270;
          _1293 = _271;
          _1294 = 1.0f;
        }
        bool _1295 = (_1268 == 0);
        if (!_1295) {
          bool _1297 = (_1268 == 1);
          if (!_1297) {
            bool _1299 = (_1268 == 2);
            if (_1299) {
              bool _1301 = (_1291 > 0.010591000318527222f);
              bool _1302 = (_1292 > 0.010591000318527222f);
              bool _1303 = (_1293 > 0.010591000318527222f);
              float _1304 = _1291 * 5.555555820465088f;
              float _1305 = _1292 * 5.555555820465088f;
              float _1306 = _1293 * 5.555555820465088f;
              float _1307 = _1304 + 0.052271999418735504f;
              float _1308 = _1305 + 0.052271999418735504f;
              float _1309 = _1306 + 0.052271999418735504f;
              float _1310 = log2(_1307);
              float _1311 = log2(_1308);
              float _1312 = log2(_1309);
              float _1313 = _1310 * 0.07441160827875137f;
              float _1314 = _1311 * 0.07441160827875137f;
              float _1315 = _1312 * 0.07441160827875137f;
              float _1316 = _1313 + 0.3855369985103607f;
              float _1317 = _1314 + 0.3855369985103607f;
              float _1318 = _1315 + 0.3855369985103607f;
              float _1319 = _1291 * 5.367654800415039f;
              float _1320 = _1292 * 5.367654800415039f;
              float _1321 = _1293 * 5.367654800415039f;
              float _1322 = _1319 + 0.09280899912118912f;
              float _1323 = _1320 + 0.09280899912118912f;
              float _1324 = _1321 + 0.09280899912118912f;
              float _1325 = select(_1301, _1316, _1322);
              float _1326 = select(_1302, _1317, _1323);
              float _1327 = select(_1303, _1318, _1324);
              _1357 = _1325;
              _1358 = _1326;
              _1359 = _1327;
            } else {
              _1357 = _1291;
              _1358 = _1292;
              _1359 = _1293;
            }
          } else {
            bool _1329 = (_1291 <= 0.0031308000907301903f);
            bool _1330 = (_1292 <= 0.0031308000907301903f);
            bool _1331 = (_1293 <= 0.0031308000907301903f);
            float _1332 = _1291 * 12.920000076293945f;
            float _1333 = _1292 * 12.920000076293945f;
            float _1334 = _1293 * 12.920000076293945f;
            float _1335 = abs(_1291);
            float _1336 = abs(_1292);
            float _1337 = abs(_1293);
            float _1338 = log2(_1335);
            float _1339 = log2(_1336);
            float _1340 = log2(_1337);
            float _1341 = _1338 * 0.4166666567325592f;
            float _1342 = _1339 * 0.4166666567325592f;
            float _1343 = _1340 * 0.4166666567325592f;
            float _1344 = exp2(_1341);
            float _1345 = exp2(_1342);
            float _1346 = exp2(_1343);
            float _1347 = _1344 * 1.0549999475479126f;
            float _1348 = _1345 * 1.0549999475479126f;
            float _1349 = _1346 * 1.0549999475479126f;
            float _1350 = _1347 + -0.054999999701976776f;
            float _1351 = _1348 + -0.054999999701976776f;
            float _1352 = _1349 + -0.054999999701976776f;
            float _1353 = select(_1329, _1332, _1350);
            float _1354 = select(_1330, _1333, _1351);
            float _1355 = select(_1331, _1334, _1352);
            _1357 = _1353;
            _1358 = _1354;
            _1359 = _1355;
          }
        } else {
          _1357 = _1291;
          _1358 = _1292;
          _1359 = _1293;
        }
        float _1360 = (COM_352[5].InputLutSettings_000) * _1357;
        float _1361 = (COM_352[5].InputLutSettings_000) * _1358;
        float _1362 = (COM_352[5].InputLutSettings_000) * _1359;
        float _1364 = _1360 + (COM_352[5].InputLutSettings_004);
        float _1365 = _1361 + (COM_352[5].InputLutSettings_004);
        float _1366 = _1362 + (COM_352[5].InputLutSettings_004);
        float4 _1368 = t0[5u].SampleLevel(s0, float3(_1364, _1365, _1366), 0.0f);
        bool _1372 = (_1270 == 0);
        if (!_1372) {
          bool _1374 = (_1270 == 1);
          if (!_1374) {
            bool _1376 = (_1270 == 2);
            if (_1376) {
              bool _1378 = (_1368.x > 0.1496579945087433f);
              bool _1379 = (_1368.y > 0.1496579945087433f);
              bool _1380 = (_1368.z > 0.1496579945087433f);
              float _1381 = _1368.x + -0.3855369985103607f;
              float _1382 = _1368.y + -0.3855369985103607f;
              float _1383 = _1368.z + -0.3855369985103607f;
              float _1384 = _1381 * 13.438764572143555f;
              float _1385 = _1382 * 13.438764572143555f;
              float _1386 = _1383 * 13.438764572143555f;
              float _1387 = exp2(_1384);
              float _1388 = exp2(_1385);
              float _1389 = exp2(_1386);
              float _1390 = _1387 + -2.0f;
              float _1391 = _1388 + -2.0f;
              float _1392 = _1389 + -2.0f;
              float _1393 = _1390 * 0.17999999225139618f;
              float _1394 = _1391 * 0.17999999225139618f;
              float _1395 = _1392 * 0.17999999225139618f;
              float _1396 = _1368.x + -0.09280899912118912f;
              float _1397 = _1368.y + -0.09280899912118912f;
              float _1398 = _1368.z + -0.09280899912118912f;
              float _1399 = _1396 * 0.1863010972738266f;
              float _1400 = _1397 * 0.1863010972738266f;
              float _1401 = _1398 * 0.1863010972738266f;
              float _1402 = select(_1378, _1393, _1399);
              float _1403 = select(_1379, _1394, _1400);
              float _1404 = select(_1380, _1395, _1401);
              _1434 = _1402;
              _1435 = _1403;
              _1436 = _1404;
            } else {
              _1434 = _1368.x;
              _1435 = _1368.y;
              _1436 = _1368.z;
            }
          } else {
            bool _1406 = (_1368.x <= 0.040449999272823334f);
            bool _1407 = (_1368.y <= 0.040449999272823334f);
            bool _1408 = (_1368.z <= 0.040449999272823334f);
            float _1409 = _1368.x * 0.07739938050508499f;
            float _1410 = _1368.y * 0.07739938050508499f;
            float _1411 = _1368.z * 0.07739938050508499f;
            float _1412 = _1368.x + 0.054999999701976776f;
            float _1413 = _1368.y + 0.054999999701976776f;
            float _1414 = _1368.z + 0.054999999701976776f;
            float _1415 = _1412 * 0.9478673338890076f;
            float _1416 = _1413 * 0.9478673338890076f;
            float _1417 = _1414 * 0.9478673338890076f;
            float _1418 = abs(_1415);
            float _1419 = abs(_1416);
            float _1420 = abs(_1417);
            float _1421 = log2(_1418);
            float _1422 = log2(_1419);
            float _1423 = log2(_1420);
            float _1424 = _1421 * 2.4000000953674316f;
            float _1425 = _1422 * 2.4000000953674316f;
            float _1426 = _1423 * 2.4000000953674316f;
            float _1427 = exp2(_1424);
            float _1428 = exp2(_1425);
            float _1429 = exp2(_1426);
            float _1430 = select(_1406, _1409, _1427);
            float _1431 = select(_1407, _1410, _1428);
            float _1432 = select(_1408, _1411, _1429);
            _1434 = _1430;
            _1435 = _1431;
            _1436 = _1432;
          }
        } else {
          _1434 = _1368.x;
          _1435 = _1368.y;
          _1436 = _1368.z;
        }
        float _1437 = _1434 / _1294;
        float _1438 = _1435 / _1294;
        float _1439 = _1436 / _1294;
        _1441 = _1437;
        _1442 = _1438;
        _1443 = _1439;
      } else {
        _1441 = _269;
        _1442 = _270;
        _1443 = _271;
      }
      float _1446 = (COM_352[5].InputLutSettings_008) * _1441;
      float _1447 = (COM_352[5].InputLutSettings_008) * _1442;
      float _1448 = (COM_352[5].InputLutSettings_008) * _1443;
      float _1449 = _1446 + _1255;
      float _1450 = _1447 + _1256;
      float _1451 = _1448 + _1257;
      _1453 = _1449;
      _1454 = _1450;
      _1455 = _1451;
    } else {
      _1453 = _1255;
      _1454 = _1256;
      _1455 = _1257;
    }
    bool _1458 = ((uint)COM_480 > (uint)6);
    if (_1458) {
      bool _1462 = ((COM_352[6].InputLutSettings_000) > 0.0f);
      if (_1462) {
        int _1466 = (COM_352[6].InputLutSettings_012) & 15;
        int _1467 = (uint)((int)(COM_352[6].InputLutSettings_012)) >> 4;
        int _1468 = _1467 & 15;
        bool _1469 = ((uint)_1466 < (uint)2);
        if (_1469) {
          float _1471 = max(_269, _270);
          float _1472 = max(_1471, _271);
          float _1473 = max(_1472, 9.999999974752427e-07f);
          float _1474 = _1473 * 1.9047620296478271f;
          float _1475 = 5.809524059295654f - _1474;
          float _1476 = _1475 * _1473;
          float _1477 = _1476 + -0.42976200580596924f;
          float _1478 = _1477 * 0.25f;
          float _1479 = 1.0f - _1473;
          float _1480 = abs(_1479);
          bool _1481 = (_1480 < 0.5249999761581421f);
          float _1482 = saturate(_1473);
          float _1483 = select(_1481, _1478, _1482);
          float _1484 = _1483 / _1473;
          float _1485 = _1484 * _269;
          float _1486 = _1484 * _270;
          float _1487 = _1484 * _271;
          _1489 = _1485;
          _1490 = _1486;
          _1491 = _1487;
          _1492 = _1484;
        } else {
          _1489 = _269;
          _1490 = _270;
          _1491 = _271;
          _1492 = 1.0f;
        }
        bool _1493 = (_1466 == 0);
        if (!_1493) {
          bool _1495 = (_1466 == 1);
          if (!_1495) {
            bool _1497 = (_1466 == 2);
            if (_1497) {
              bool _1499 = (_1489 > 0.010591000318527222f);
              bool _1500 = (_1490 > 0.010591000318527222f);
              bool _1501 = (_1491 > 0.010591000318527222f);
              float _1502 = _1489 * 5.555555820465088f;
              float _1503 = _1490 * 5.555555820465088f;
              float _1504 = _1491 * 5.555555820465088f;
              float _1505 = _1502 + 0.052271999418735504f;
              float _1506 = _1503 + 0.052271999418735504f;
              float _1507 = _1504 + 0.052271999418735504f;
              float _1508 = log2(_1505);
              float _1509 = log2(_1506);
              float _1510 = log2(_1507);
              float _1511 = _1508 * 0.07441160827875137f;
              float _1512 = _1509 * 0.07441160827875137f;
              float _1513 = _1510 * 0.07441160827875137f;
              float _1514 = _1511 + 0.3855369985103607f;
              float _1515 = _1512 + 0.3855369985103607f;
              float _1516 = _1513 + 0.3855369985103607f;
              float _1517 = _1489 * 5.367654800415039f;
              float _1518 = _1490 * 5.367654800415039f;
              float _1519 = _1491 * 5.367654800415039f;
              float _1520 = _1517 + 0.09280899912118912f;
              float _1521 = _1518 + 0.09280899912118912f;
              float _1522 = _1519 + 0.09280899912118912f;
              float _1523 = select(_1499, _1514, _1520);
              float _1524 = select(_1500, _1515, _1521);
              float _1525 = select(_1501, _1516, _1522);
              _1555 = _1523;
              _1556 = _1524;
              _1557 = _1525;
            } else {
              _1555 = _1489;
              _1556 = _1490;
              _1557 = _1491;
            }
          } else {
            bool _1527 = (_1489 <= 0.0031308000907301903f);
            bool _1528 = (_1490 <= 0.0031308000907301903f);
            bool _1529 = (_1491 <= 0.0031308000907301903f);
            float _1530 = _1489 * 12.920000076293945f;
            float _1531 = _1490 * 12.920000076293945f;
            float _1532 = _1491 * 12.920000076293945f;
            float _1533 = abs(_1489);
            float _1534 = abs(_1490);
            float _1535 = abs(_1491);
            float _1536 = log2(_1533);
            float _1537 = log2(_1534);
            float _1538 = log2(_1535);
            float _1539 = _1536 * 0.4166666567325592f;
            float _1540 = _1537 * 0.4166666567325592f;
            float _1541 = _1538 * 0.4166666567325592f;
            float _1542 = exp2(_1539);
            float _1543 = exp2(_1540);
            float _1544 = exp2(_1541);
            float _1545 = _1542 * 1.0549999475479126f;
            float _1546 = _1543 * 1.0549999475479126f;
            float _1547 = _1544 * 1.0549999475479126f;
            float _1548 = _1545 + -0.054999999701976776f;
            float _1549 = _1546 + -0.054999999701976776f;
            float _1550 = _1547 + -0.054999999701976776f;
            float _1551 = select(_1527, _1530, _1548);
            float _1552 = select(_1528, _1531, _1549);
            float _1553 = select(_1529, _1532, _1550);
            _1555 = _1551;
            _1556 = _1552;
            _1557 = _1553;
          }
        } else {
          _1555 = _1489;
          _1556 = _1490;
          _1557 = _1491;
        }
        float _1558 = (COM_352[6].InputLutSettings_000) * _1555;
        float _1559 = (COM_352[6].InputLutSettings_000) * _1556;
        float _1560 = (COM_352[6].InputLutSettings_000) * _1557;
        float _1562 = _1558 + (COM_352[6].InputLutSettings_004);
        float _1563 = _1559 + (COM_352[6].InputLutSettings_004);
        float _1564 = _1560 + (COM_352[6].InputLutSettings_004);
        float4 _1566 = t0[6u].SampleLevel(s0, float3(_1562, _1563, _1564), 0.0f);
        bool _1570 = (_1468 == 0);
        if (!_1570) {
          bool _1572 = (_1468 == 1);
          if (!_1572) {
            bool _1574 = (_1468 == 2);
            if (_1574) {
              bool _1576 = (_1566.x > 0.1496579945087433f);
              bool _1577 = (_1566.y > 0.1496579945087433f);
              bool _1578 = (_1566.z > 0.1496579945087433f);
              float _1579 = _1566.x + -0.3855369985103607f;
              float _1580 = _1566.y + -0.3855369985103607f;
              float _1581 = _1566.z + -0.3855369985103607f;
              float _1582 = _1579 * 13.438764572143555f;
              float _1583 = _1580 * 13.438764572143555f;
              float _1584 = _1581 * 13.438764572143555f;
              float _1585 = exp2(_1582);
              float _1586 = exp2(_1583);
              float _1587 = exp2(_1584);
              float _1588 = _1585 + -2.0f;
              float _1589 = _1586 + -2.0f;
              float _1590 = _1587 + -2.0f;
              float _1591 = _1588 * 0.17999999225139618f;
              float _1592 = _1589 * 0.17999999225139618f;
              float _1593 = _1590 * 0.17999999225139618f;
              float _1594 = _1566.x + -0.09280899912118912f;
              float _1595 = _1566.y + -0.09280899912118912f;
              float _1596 = _1566.z + -0.09280899912118912f;
              float _1597 = _1594 * 0.1863010972738266f;
              float _1598 = _1595 * 0.1863010972738266f;
              float _1599 = _1596 * 0.1863010972738266f;
              float _1600 = select(_1576, _1591, _1597);
              float _1601 = select(_1577, _1592, _1598);
              float _1602 = select(_1578, _1593, _1599);
              _1632 = _1600;
              _1633 = _1601;
              _1634 = _1602;
            } else {
              _1632 = _1566.x;
              _1633 = _1566.y;
              _1634 = _1566.z;
            }
          } else {
            bool _1604 = (_1566.x <= 0.040449999272823334f);
            bool _1605 = (_1566.y <= 0.040449999272823334f);
            bool _1606 = (_1566.z <= 0.040449999272823334f);
            float _1607 = _1566.x * 0.07739938050508499f;
            float _1608 = _1566.y * 0.07739938050508499f;
            float _1609 = _1566.z * 0.07739938050508499f;
            float _1610 = _1566.x + 0.054999999701976776f;
            float _1611 = _1566.y + 0.054999999701976776f;
            float _1612 = _1566.z + 0.054999999701976776f;
            float _1613 = _1610 * 0.9478673338890076f;
            float _1614 = _1611 * 0.9478673338890076f;
            float _1615 = _1612 * 0.9478673338890076f;
            float _1616 = abs(_1613);
            float _1617 = abs(_1614);
            float _1618 = abs(_1615);
            float _1619 = log2(_1616);
            float _1620 = log2(_1617);
            float _1621 = log2(_1618);
            float _1622 = _1619 * 2.4000000953674316f;
            float _1623 = _1620 * 2.4000000953674316f;
            float _1624 = _1621 * 2.4000000953674316f;
            float _1625 = exp2(_1622);
            float _1626 = exp2(_1623);
            float _1627 = exp2(_1624);
            float _1628 = select(_1604, _1607, _1625);
            float _1629 = select(_1605, _1608, _1626);
            float _1630 = select(_1606, _1609, _1627);
            _1632 = _1628;
            _1633 = _1629;
            _1634 = _1630;
          }
        } else {
          _1632 = _1566.x;
          _1633 = _1566.y;
          _1634 = _1566.z;
        }
        float _1635 = _1632 / _1492;
        float _1636 = _1633 / _1492;
        float _1637 = _1634 / _1492;
        _1639 = _1635;
        _1640 = _1636;
        _1641 = _1637;
      } else {
        _1639 = _269;
        _1640 = _270;
        _1641 = _271;
      }
      float _1644 = (COM_352[6].InputLutSettings_008) * _1639;
      float _1645 = (COM_352[6].InputLutSettings_008) * _1640;
      float _1646 = (COM_352[6].InputLutSettings_008) * _1641;
      float _1647 = _1644 + _1453;
      float _1648 = _1645 + _1454;
      float _1649 = _1646 + _1455;
      _1651 = _1647;
      _1652 = _1648;
      _1653 = _1649;
    } else {
      _1651 = _1453;
      _1652 = _1454;
      _1653 = _1455;
    }
    bool _1656 = ((uint)COM_480 > (uint)7);
    if (_1656) {
      bool _1660 = ((COM_352[7].InputLutSettings_000) > 0.0f);
      if (_1660) {
        int _1664 = (COM_352[7].InputLutSettings_012) & 15;
        int _1665 = (uint)((int)(COM_352[7].InputLutSettings_012)) >> 4;
        int _1666 = _1665 & 15;
        bool _1667 = ((uint)_1664 < (uint)2);
        if (_1667) {
          float _1669 = max(_269, _270);
          float _1670 = max(_1669, _271);
          float _1671 = max(_1670, 9.999999974752427e-07f);
          float _1672 = _1671 * 1.9047620296478271f;
          float _1673 = 5.809524059295654f - _1672;
          float _1674 = _1673 * _1671;
          float _1675 = _1674 + -0.42976200580596924f;
          float _1676 = _1675 * 0.25f;
          float _1677 = 1.0f - _1671;
          float _1678 = abs(_1677);
          bool _1679 = (_1678 < 0.5249999761581421f);
          float _1680 = saturate(_1671);
          float _1681 = select(_1679, _1676, _1680);
          float _1682 = _1681 / _1671;
          float _1683 = _1682 * _269;
          float _1684 = _1682 * _270;
          float _1685 = _1682 * _271;
          _1687 = _1683;
          _1688 = _1684;
          _1689 = _1685;
          _1690 = _1682;
        } else {
          _1687 = _269;
          _1688 = _270;
          _1689 = _271;
          _1690 = 1.0f;
        }
        bool _1691 = (_1664 == 0);
        if (!_1691) {
          bool _1693 = (_1664 == 1);
          if (!_1693) {
            bool _1695 = (_1664 == 2);
            if (_1695) {
              bool _1697 = (_1687 > 0.010591000318527222f);
              bool _1698 = (_1688 > 0.010591000318527222f);
              bool _1699 = (_1689 > 0.010591000318527222f);
              float _1700 = _1687 * 5.555555820465088f;
              float _1701 = _1688 * 5.555555820465088f;
              float _1702 = _1689 * 5.555555820465088f;
              float _1703 = _1700 + 0.052271999418735504f;
              float _1704 = _1701 + 0.052271999418735504f;
              float _1705 = _1702 + 0.052271999418735504f;
              float _1706 = log2(_1703);
              float _1707 = log2(_1704);
              float _1708 = log2(_1705);
              float _1709 = _1706 * 0.07441160827875137f;
              float _1710 = _1707 * 0.07441160827875137f;
              float _1711 = _1708 * 0.07441160827875137f;
              float _1712 = _1709 + 0.3855369985103607f;
              float _1713 = _1710 + 0.3855369985103607f;
              float _1714 = _1711 + 0.3855369985103607f;
              float _1715 = _1687 * 5.367654800415039f;
              float _1716 = _1688 * 5.367654800415039f;
              float _1717 = _1689 * 5.367654800415039f;
              float _1718 = _1715 + 0.09280899912118912f;
              float _1719 = _1716 + 0.09280899912118912f;
              float _1720 = _1717 + 0.09280899912118912f;
              float _1721 = select(_1697, _1712, _1718);
              float _1722 = select(_1698, _1713, _1719);
              float _1723 = select(_1699, _1714, _1720);
              _1753 = _1721;
              _1754 = _1722;
              _1755 = _1723;
            } else {
              _1753 = _1687;
              _1754 = _1688;
              _1755 = _1689;
            }
          } else {
            bool _1725 = (_1687 <= 0.0031308000907301903f);
            bool _1726 = (_1688 <= 0.0031308000907301903f);
            bool _1727 = (_1689 <= 0.0031308000907301903f);
            float _1728 = _1687 * 12.920000076293945f;
            float _1729 = _1688 * 12.920000076293945f;
            float _1730 = _1689 * 12.920000076293945f;
            float _1731 = abs(_1687);
            float _1732 = abs(_1688);
            float _1733 = abs(_1689);
            float _1734 = log2(_1731);
            float _1735 = log2(_1732);
            float _1736 = log2(_1733);
            float _1737 = _1734 * 0.4166666567325592f;
            float _1738 = _1735 * 0.4166666567325592f;
            float _1739 = _1736 * 0.4166666567325592f;
            float _1740 = exp2(_1737);
            float _1741 = exp2(_1738);
            float _1742 = exp2(_1739);
            float _1743 = _1740 * 1.0549999475479126f;
            float _1744 = _1741 * 1.0549999475479126f;
            float _1745 = _1742 * 1.0549999475479126f;
            float _1746 = _1743 + -0.054999999701976776f;
            float _1747 = _1744 + -0.054999999701976776f;
            float _1748 = _1745 + -0.054999999701976776f;
            float _1749 = select(_1725, _1728, _1746);
            float _1750 = select(_1726, _1729, _1747);
            float _1751 = select(_1727, _1730, _1748);
            _1753 = _1749;
            _1754 = _1750;
            _1755 = _1751;
          }
        } else {
          _1753 = _1687;
          _1754 = _1688;
          _1755 = _1689;
        }
        float _1756 = (COM_352[7].InputLutSettings_000) * _1753;
        float _1757 = (COM_352[7].InputLutSettings_000) * _1754;
        float _1758 = (COM_352[7].InputLutSettings_000) * _1755;
        float _1760 = _1756 + (COM_352[7].InputLutSettings_004);
        float _1761 = _1757 + (COM_352[7].InputLutSettings_004);
        float _1762 = _1758 + (COM_352[7].InputLutSettings_004);
        float4 _1764 = t0[7u].SampleLevel(s0, float3(_1760, _1761, _1762), 0.0f);
        bool _1768 = (_1666 == 0);
        if (!_1768) {
          bool _1770 = (_1666 == 1);
          if (!_1770) {
            bool _1772 = (_1666 == 2);
            if (_1772) {
              bool _1774 = (_1764.x > 0.1496579945087433f);
              bool _1775 = (_1764.y > 0.1496579945087433f);
              bool _1776 = (_1764.z > 0.1496579945087433f);
              float _1777 = _1764.x + -0.3855369985103607f;
              float _1778 = _1764.y + -0.3855369985103607f;
              float _1779 = _1764.z + -0.3855369985103607f;
              float _1780 = _1777 * 13.438764572143555f;
              float _1781 = _1778 * 13.438764572143555f;
              float _1782 = _1779 * 13.438764572143555f;
              float _1783 = exp2(_1780);
              float _1784 = exp2(_1781);
              float _1785 = exp2(_1782);
              float _1786 = _1783 + -2.0f;
              float _1787 = _1784 + -2.0f;
              float _1788 = _1785 + -2.0f;
              float _1789 = _1786 * 0.17999999225139618f;
              float _1790 = _1787 * 0.17999999225139618f;
              float _1791 = _1788 * 0.17999999225139618f;
              float _1792 = _1764.x + -0.09280899912118912f;
              float _1793 = _1764.y + -0.09280899912118912f;
              float _1794 = _1764.z + -0.09280899912118912f;
              float _1795 = _1792 * 0.1863010972738266f;
              float _1796 = _1793 * 0.1863010972738266f;
              float _1797 = _1794 * 0.1863010972738266f;
              float _1798 = select(_1774, _1789, _1795);
              float _1799 = select(_1775, _1790, _1796);
              float _1800 = select(_1776, _1791, _1797);
              _1830 = _1798;
              _1831 = _1799;
              _1832 = _1800;
            } else {
              _1830 = _1764.x;
              _1831 = _1764.y;
              _1832 = _1764.z;
            }
          } else {
            bool _1802 = (_1764.x <= 0.040449999272823334f);
            bool _1803 = (_1764.y <= 0.040449999272823334f);
            bool _1804 = (_1764.z <= 0.040449999272823334f);
            float _1805 = _1764.x * 0.07739938050508499f;
            float _1806 = _1764.y * 0.07739938050508499f;
            float _1807 = _1764.z * 0.07739938050508499f;
            float _1808 = _1764.x + 0.054999999701976776f;
            float _1809 = _1764.y + 0.054999999701976776f;
            float _1810 = _1764.z + 0.054999999701976776f;
            float _1811 = _1808 * 0.9478673338890076f;
            float _1812 = _1809 * 0.9478673338890076f;
            float _1813 = _1810 * 0.9478673338890076f;
            float _1814 = abs(_1811);
            float _1815 = abs(_1812);
            float _1816 = abs(_1813);
            float _1817 = log2(_1814);
            float _1818 = log2(_1815);
            float _1819 = log2(_1816);
            float _1820 = _1817 * 2.4000000953674316f;
            float _1821 = _1818 * 2.4000000953674316f;
            float _1822 = _1819 * 2.4000000953674316f;
            float _1823 = exp2(_1820);
            float _1824 = exp2(_1821);
            float _1825 = exp2(_1822);
            float _1826 = select(_1802, _1805, _1823);
            float _1827 = select(_1803, _1806, _1824);
            float _1828 = select(_1804, _1807, _1825);
            _1830 = _1826;
            _1831 = _1827;
            _1832 = _1828;
          }
        } else {
          _1830 = _1764.x;
          _1831 = _1764.y;
          _1832 = _1764.z;
        }
        float _1833 = _1830 / _1690;
        float _1834 = _1831 / _1690;
        float _1835 = _1832 / _1690;
        _1837 = _1833;
        _1838 = _1834;
        _1839 = _1835;
      } else {
        _1837 = _269;
        _1838 = _270;
        _1839 = _271;
      }
      float _1842 = (COM_352[7].InputLutSettings_008) * _1837;
      float _1843 = (COM_352[7].InputLutSettings_008) * _1838;
      float _1844 = (COM_352[7].InputLutSettings_008) * _1839;
      float _1845 = _1842 + _1651;
      float _1846 = _1843 + _1652;
      float _1847 = _1844 + _1653;
      _1849 = _1845;
      _1850 = _1846;
      _1851 = _1847;
    } else {
      _1849 = _1651;
      _1850 = _1652;
      _1851 = _1653;
    }
  } else {
    _1849 = _269;
    _1850 = _270;
    _1851 = _271;
  }
  float _1854 = COM_504 * _1849;
  float _1855 = COM_504 * _1850;
  float _1856 = COM_504 * _1851;
  float _1857 = _1854 * 0.41239088773727417f;
  float _1858 = mad(0.35758429765701294f, _1855, _1857);
  float _1859 = mad(0.18048083782196045f, _1856, _1858);
  float _1860 = _1854 * 0.21263906359672546f;
  float _1861 = mad(0.7151685953140259f, _1855, _1860);
  float _1862 = mad(0.07219233363866806f, _1856, _1861);
  float _1863 = _1854 * 0.019330820068717003f;
  float _1864 = mad(0.11919472366571426f, _1855, _1863);
  float _1865 = mad(0.9505323171615601f, _1856, _1864);
  float _1866 = _1859 * 1.0130300521850586f;
  float _1867 = mad(0.006105309817939997f, _1862, _1866);
  float _1868 = mad(-0.014971000142395496f, _1865, _1867);
  float _1869 = _1859 * 0.007698229979723692f;
  float _1870 = mad(0.9981650114059448f, _1862, _1869);
  float _1871 = mad(-0.005032029934227467f, _1865, _1870);
  float _1872 = _1859 * -0.0028413101099431515f;
  float _1873 = mad(0.004685159772634506f, _1862, _1872);
  float _1874 = mad(0.9245070219039917f, _1865, _1873);
  float _1875 = _1868 * 1.0498110055923462f;
  float _1876 = mad(-0.0f, _1871, _1875);
  float _1877 = mad(-9.747999865794554e-05f, _1874, _1876);
  float _1878 = _1868 * -0.495902955532074f;
  float _1879 = mad(1.3733129501342773f, _1871, _1878);
  float _1880 = mad(0.09824003279209137f, _1874, _1879);
  float _1881 = _1868 * 3.999999975690116e-08f;
  float _1882 = mad(-0.0f, _1871, _1881);
  float _1883 = mad(0.9912521243095398f, _1874, _1882);
  float _1887 = COM_128.STonemappingACES2019_112.Chromaticities_024.x / COM_128.STonemappingACES2019_112.Chromaticities_024.y;
  float _1888 = 1.0f - COM_128.STonemappingACES2019_112.Chromaticities_024.x;
  float _1889 = _1888 - COM_128.STonemappingACES2019_112.Chromaticities_024.y;
  float _1894 = COM_128.STonemappingACES2019_112.Chromaticities_016.y - COM_128.STonemappingACES2019_112.Chromaticities_008.y;
  float _1895 = _1894 * COM_128.STonemappingACES2019_112.Chromaticities_000.x;
  float _1898 = COM_128.STonemappingACES2019_112.Chromaticities_008.y - COM_128.STonemappingACES2019_112.Chromaticities_000.y;
  float _1899 = _1898 * COM_128.STonemappingACES2019_112.Chromaticities_016.x;
  float _1900 = _1899 + _1895;
  float _1902 = COM_128.STonemappingACES2019_112.Chromaticities_000.y - COM_128.STonemappingACES2019_112.Chromaticities_016.y;
  float _1903 = _1902 * COM_128.STonemappingACES2019_112.Chromaticities_008.x;
  float _1904 = _1900 + _1903;
  float _1905 = _1894 * _1887;
  float _1906 = COM_128.STonemappingACES2019_112.Chromaticities_016.y + -1.0f;
  float _1907 = _1889 + COM_128.STonemappingACES2019_112.Chromaticities_024.x;
  float _1908 = _1907 / COM_128.STonemappingACES2019_112.Chromaticities_024.y;
  float _1909 = COM_128.STonemappingACES2019_112.Chromaticities_016.y * _1908;
  float _1910 = _1906 + _1909;
  float _1911 = _1910 * COM_128.STonemappingACES2019_112.Chromaticities_008.x;
  float _1912 = _1905 - _1911;
  float _1913 = COM_128.STonemappingACES2019_112.Chromaticities_008.y + -1.0f;
  float _1914 = COM_128.STonemappingACES2019_112.Chromaticities_008.y * _1908;
  float _1915 = _1913 + _1914;
  float _1916 = _1915 * COM_128.STonemappingACES2019_112.Chromaticities_016.x;
  float _1917 = _1912 + _1916;
  float _1918 = _1917 / _1904;
  float _1919 = _1902 * _1887;
  float _1920 = _1910 * COM_128.STonemappingACES2019_112.Chromaticities_000.x;
  float _1921 = _1920 + _1919;
  float _1922 = COM_128.STonemappingACES2019_112.Chromaticities_000.y + -1.0f;
  float _1923 = COM_128.STonemappingACES2019_112.Chromaticities_000.y * _1908;
  float _1924 = _1922 + _1923;
  float _1925 = _1924 * COM_128.STonemappingACES2019_112.Chromaticities_016.x;
  float _1926 = _1921 - _1925;
  float _1927 = _1926 / _1904;
  float _1928 = _1898 * _1887;
  float _1929 = _1915 * COM_128.STonemappingACES2019_112.Chromaticities_000.x;
  float _1930 = _1928 - _1929;
  float _1931 = _1924 * COM_128.STonemappingACES2019_112.Chromaticities_008.x;
  float _1932 = _1930 + _1931;
  float _1933 = _1932 / _1904;
  float _1934 = COM_128.STonemappingACES2019_112.Chromaticities_000.x * _1918;
  float _1935 = COM_128.STonemappingACES2019_112.Chromaticities_000.y * _1918;
  float _1936 = 1.0f - COM_128.STonemappingACES2019_112.Chromaticities_000.x;
  float _1937 = _1936 - COM_128.STonemappingACES2019_112.Chromaticities_000.y;
  float _1938 = _1937 * _1918;
  float _1939 = COM_128.STonemappingACES2019_112.Chromaticities_008.x * _1927;
  float _1940 = COM_128.STonemappingACES2019_112.Chromaticities_008.y * _1927;
  float _1941 = 1.0f - COM_128.STonemappingACES2019_112.Chromaticities_008.x;
  float _1942 = _1941 - COM_128.STonemappingACES2019_112.Chromaticities_008.y;
  float _1943 = _1942 * _1927;
  float _1944 = COM_128.STonemappingACES2019_112.Chromaticities_016.x * _1933;
  float _1945 = COM_128.STonemappingACES2019_112.Chromaticities_016.y * _1933;
  float _1946 = 1.0f - COM_128.STonemappingACES2019_112.Chromaticities_016.x;
  float _1947 = _1946 - COM_128.STonemappingACES2019_112.Chromaticities_016.y;
  float _1948 = _1947 * _1933;
  float _1949 = _1948 * _1940;
  float _1950 = _1945 * _1943;
  float _1951 = _1949 - _1950;
  float _1952 = _1951 * _1934;
  float _1953 = _1948 * _1935;
  float _1954 = _1945 * _1938;
  float _1955 = _1953 - _1954;
  float _1956 = _1955 * _1939;
  float _1957 = _1943 * _1935;
  float _1958 = _1940 * _1938;
  float _1959 = _1957 - _1958;
  float _1960 = _1959 * _1944;
  float _1961 = _1960 - _1956;
  float _1962 = _1961 + _1952;
  float _1963 = 1.0f / _1962;
  float _1964 = _1951 * _1963;
  float _1965 = _1948 * _1939;
  float _1966 = _1944 * _1943;
  float _1967 = _1965 - _1966;
  float _1968 = _1963 * _1967;
  float _1969 = -0.0f - _1968;
  float _1970 = _1945 * _1939;
  float _1971 = _1944 * _1940;
  float _1972 = _1970 - _1971;
  float _1973 = _1972 * _1963;
  float _1974 = _1948 * _1934;
  float _1975 = _1944 * _1938;
  float _1976 = _1974 - _1975;
  float _1977 = _1976 * _1963;
  float _1978 = _1945 * _1934;
  float _1979 = _1944 * _1935;
  float _1980 = _1978 - _1979;
  float _1981 = _1963 * _1980;
  float _1982 = -0.0f - _1981;
  float _1983 = _1959 * _1963;
  float _1984 = _1943 * _1934;
  float _1985 = _1938 * _1939;
  float _1986 = _1984 - _1985;
  float _1987 = _1963 * _1986;
  float _1988 = -0.0f - _1987;
  float _1989 = _1940 * _1934;
  float _1990 = _1939 * _1935;
  float _1991 = _1989 - _1990;
  float _1992 = _1963 * _1991;
  float _1996 = log2(COM_128.STonemappingACES2019_176);
  float _1997 = _1996 * 0.130824014544487f;
  float _1998 = _1997 + 1.738351821899414f;
  float _1999 = saturate(_1998);
  float _2000 = _1999 * 2.0f;
  float _2001 = 3.0f - _2000;
  float _2002 = _1999 * _1999;
  float _2003 = _2002 * 8.5f;
  float _2004 = _2003 * _2001;
  float _2005 = _2004 + -15.0f;
  float _2006 = exp2(_2005);
  float _2007 = _2006 * 0.18000000715255737f;
  float _2008 = log2(COM_128.STonemappingACES2019_184);
  float _2009 = _2008 * 0.12982377409934998f;
  float _2010 = _2009 + -0.7250609397888184f;
  float _2011 = saturate(_2010);
  float _2012 = _2011 * 2.0f;
  float _2013 = 3.0f - _2012;
  float _2014 = _2011 * _2011;
  float _2015 = _2014 * 11.5f;
  float _2016 = _2015 * _2013;
  float _2017 = _2016 + 6.5f;
  float _2018 = exp2(_2017);
  float _2019 = _2018 * 0.18000000715255737f;
  float _2020 = log2(_2007);
  float _2021 = _1996 * 0.3010300099849701f;
  float _2022 = _2020 * 0.07776608318090439f;
  float _2023 = _2022 + 0.8736292719841003f;
  float _2024 = 0.48885345458984375f - _2022;
  float _2025 = log2(_2006);
  float _2026 = _2025 + 15.0f;
  float _2027 = _2026 * 0.11764705926179886f;
  float _2028 = saturate(_2027);
  float _2029 = _2028 * 2.0f;
  float _2030 = 3.0f - _2029;
  float _2031 = _2028 * _2028;
  float _2032 = _2031 * 0.16999998688697815f;
  float _2033 = _2032 * _2030;
  float _2034 = _2033 + 0.18000000715255737f;
  float _2035 = 0.6812413334846497f - _2021;
  float _2036 = _2034 * _2035;
  float _2037 = _2036 + _2021;
  float _2038 = log2(_2019);
  float _2039 = _2038 * 0.07776608318090439f;
  float _2040 = 0.48885345458984375f - _2039;
  float _2041 = _2039 + 0.8736292719841003f;
  float _2042 = _2008 * 0.3010300099849701f;
  float _2043 = log2(_2018);
  float _2044 = _2043 + -6.5f;
  float _2045 = _2044 * 0.08695652335882187f;
  float _2046 = saturate(_2045);
  float _2047 = _2046 * 2.0f;
  float _2048 = 3.0f - _2047;
  float _2049 = _2046 * _2046;
  float _2050 = _2049 * 0.009999990463256836f;
  float _2051 = _2050 * _2048;
  float _2052 = _2051 + 0.8899999856948853f;
  float _2053 = _2042 + -0.6812413334846497f;
  float _2054 = _2052 * _2053;
  float _2055 = _2054 + 0.6812413334846497f;
  float _2056 = exp2(_2020);
  float _2057 = exp2(_2038);
  float _2059 = log2(_2056);
  float _2060 = _2059 * 0.10034333914518356f;
  float _2061 = -0.24824249744415283f - _2060;
  float _2062 = log2(_2057);
  float _2063 = _2062 * 0.10034333914518356f;
  float _2064 = _2063 + 0.24824249744415283f;
  float _2065 = _1996 + _1996;
  float _2066 = _2065 * 0.15051500499248505f;
  float _2067 = _2037 + _2021;
  float _2068 = _2067 * 0.5f;
  float _2069 = _2037 + _2023;
  float _2070 = _2069 * 0.5f;
  float _2071 = _2055 + _2041;
  float _2072 = _2071 * 0.5f;
  float _2073 = _2055 + _2042;
  float _2074 = _2073 * 0.5f;
  float _2075 = max(COM_128.STonemappingACES2019_180, 1.000000013351432e-10f);
  float _2076 = log2(_2075);
  float _2077 = _2076 * 0.3010300099849701f;
  bool _2078 = !(_2077 <= _2021);
  if (!_2078) {
    float _2080 = _2059 * 0.3010300099849701f;
    _2162 = _2080;
  } else {
    bool _2082 = (_2077 > _2021);
    bool _2083 = (_2077 <= 0.6812413334846497f);
    bool _2084 = _2083 && _2082;
    if (_2084) {
      bool _2086 = (_2077 > _2066);
      bool _2087 = (_2077 <= _2068);
      bool _2088 = _2086 && _2087;
      if (!_2088) {
        bool _2090 = (_2077 > _2068);
        bool _2091 = (_2077 <= _2070);
        bool _2092 = _2090 && _2091;
        float _2093 = select(_2092, 1.0f, 2.0f);
        float _2094 = select(_2092, _2021, _2037);
        float _2095 = select(_2092, _2037, _2023);
        float _2096 = select(_2092, _2023, _2024);
        _2098 = _2093;
        _2099 = _2094;
        _2100 = _2095;
        _2101 = _2096;
      } else {
        _2098 = 0.0f;
        _2099 = _2021;
        _2100 = _2021;
        _2101 = _2037;
      }
      float _2102 = _2099 * 0.5f;
      float _2103 = mad(_2100, -1.0f, _2102);
      float _2104 = mad(_2101, 0.5f, _2103);
      float _2105 = _2100 - _2099;
      float _2106 = mad(_2100, 0.5f, _2102);
      float _2107 = _2106 - _2077;
      float _2108 = _2105 * _2105;
      float _2109 = _2104 * 4.0f;
      float _2110 = _2109 * _2107;
      float _2111 = _2108 - _2110;
      float _2112 = sqrt(_2111);
      float _2113 = _2107 * 2.0f;
      float _2114 = -0.0f - _2105;
      float _2115 = _2114 - _2112;
      float _2116 = _2113 / _2115;
      float _2117 = _2059 * 0.3010300099849701f;
      float _2118 = _2116 + _2098;
      float _2119 = _2118 * _2061;
      float _2120 = _2117 + _2119;
      _2162 = _2120;
    } else {
      bool _2122 = (_2077 > 0.6812413334846497f);
      bool _2123 = (_2077 < _2042);
      bool _2124 = _2122 && _2123;
      if (_2124) {
        bool _2126 = (_2077 >= 0.6812413930892944f);
        bool _2127 = (_2077 <= _2072);
        bool _2128 = _2126 && _2127;
        if (!_2128) {
          bool _2130 = (_2077 > _2072);
          bool _2131 = (_2077 <= _2074);
          bool _2132 = _2130 && _2131;
          float _2133 = select(_2132, 1.0f, 2.0f);
          float _2134 = select(_2132, _2041, _2055);
          float _2135 = select(_2132, _2055, _2042);
          _2137 = _2133;
          _2138 = _2134;
          _2139 = _2135;
          _2140 = _2042;
        } else {
          _2137 = 0.0f;
          _2138 = _2040;
          _2139 = _2041;
          _2140 = _2055;
        }
        float _2141 = _2138 * 0.5f;
        float _2142 = mad(_2139, -1.0f, _2141);
        float _2143 = mad(_2140, 0.5f, _2142);
        float _2144 = _2139 - _2138;
        float _2145 = mad(_2139, 0.5f, _2141);
        float _2146 = _2145 - _2077;
        float _2147 = _2144 * _2144;
        float _2148 = _2143 * 4.0f;
        float _2149 = _2148 * _2146;
        float _2150 = _2147 - _2149;
        float _2151 = sqrt(_2150);
        float _2152 = _2146 * 2.0f;
        float _2153 = -0.0f - _2144;
        float _2154 = _2153 - _2151;
        float _2155 = _2152 / _2154;
        float _2156 = _2155 + _2137;
        float _2157 = _2156 * _2064;
        float _2158 = _2157 + -0.7447274923324585f;
        _2162 = _2158;
      } else {
        float _2160 = _2062 * 0.3010300099849701f;
        _2162 = _2160;
      }
    }
  }
  float _2163 = _2162 * 3.321928024291992f;
  float _2164 = exp2(_2163);
  float _2165 = log2(_2164);
  float _2166 = _2165 + 2.473931074142456f;
  float _2167 = _2020 - _2166;
  float _2168 = exp2(_2167);
  float _2169 = -4.947862148284912f - _2165;
  float _2170 = exp2(_2169);
  float _2171 = _2038 - _2166;
  float _2172 = exp2(_2171);
  _7[0] = _2021;
  _7[1] = _2021;
  _7[2] = _2037;
  _7[3] = _2023;
  _7[4] = _2024;
  _7[5] = _2024;
  _8[0] = _2040;
  _8[1] = _2041;
  _8[2] = _2055;
  _8[3] = _2042;
  _8[4] = _2042;
  _8[5] = _2042;
  bool _2187 = (COM_128.STonemappingACES2019_208 == 0);
  float _2188 = max(_1880, _1883);
  float _2189 = max(_1877, _2188);
  float _2190 = max(_2189, 1.000000013351432e-10f);
  float _2191 = min(_1880, _1883);
  float _2192 = min(_1877, _2191);
  float _2193 = max(_2192, 1.000000013351432e-10f);
  float _2194 = _2190 - _2193;
  float _2195 = max(_2189, 0.009999999776482582f);
  float _2196 = _2194 / _2195;
  float _2197 = _1883 - _1880;
  float _2198 = _2197 * _1883;
  float _2199 = _1880 - _1877;
  float _2200 = _2199 * _1880;
  float _2201 = _2198 + _2200;
  float _2202 = _1877 - _1883;
  float _2203 = _2202 * _1877;
  float _2204 = _2201 + _2203;
  float _2205 = sqrt(_2204);
  float _2206 = _2205 * 1.75f;
  float _2207 = _1880 + _1877;
  float _2208 = _2207 + _1883;
  float _2209 = _2208 + _2206;
  float _2210 = _2209 * 0.3333333432674408f;
  float _2211 = _2196 + -0.4000000059604645f;
  float _2212 = _2211 * 5.0f;
  float _2213 = _2211 * 2.5f;
  float _2214 = abs(_2213);
  float _2215 = 1.0f - _2214;
  float _2216 = max(_2215, 0.0f);
  bool _2217 = (_2212 > 0.0f);
  bool _2218 = (_2212 < 0.0f);
  int _2219 = (int)(uint)(_2217);
  int _2220 = (int)(uint)(_2218);
  int _2221 = _2219 - _2220;
  float _2222 = float((int)(_2221));
  float _2223 = _2216 * _2216;
  float _2224 = 1.0f - _2223;
  float _2225 = _2222 * _2224;
  float _2226 = _2225 + 1.0f;
  float _2227 = _2226 * 0.02500000037252903f;
  bool _2228 = !(_2210 <= 0.0533333346247673f);
  if (_2228) {
    bool _2230 = !(_2210 >= 0.1599999964237213f);
    if (_2230) {
      float _2232 = 0.23999999463558197f / _2209;
      float _2233 = _2232 + -0.5f;
      float _2234 = _2233 * _2227;
      _2236 = _2234;
    } else {
      _2236 = 0.0f;
    }
  } else {
    _2236 = _2227;
  }
  float _2237 = _2236 + 1.0f;
  float _2238 = _2237 * _1877;
  float _2239 = _2237 * _1880;
  float _2240 = _2237 * _1883;
  bool _2241 = (_2238 == _2239);
  bool _2242 = (_2239 == _2240);
  bool _2243 = _2241 && _2242;
  if (!_2243) {
    float _2245 = _2238 * 2.0f;
    float _2246 = _2245 - _2239;
    float _2247 = _2246 - _2240;
    float _2248 = _1880 - _1883;
    float _2249 = _2248 * 1.7320507764816284f;
    float _2250 = _2249 * _2237;
    float _2251 = _2250 / _2247;
    float _2252 = atan(_2251);
    float _2253 = _2252 + 3.1415927410125732f;
    float _2254 = _2252 + -3.1415927410125732f;
    bool _2255 = (_2247 < 0.0f);
    bool _2256 = (_2247 == 0.0f);
    bool _2257 = (_2250 >= 0.0f);
    bool _2258 = (_2250 < 0.0f);
    bool _2259 = _2257 && _2255;
    float _2260 = select(_2259, _2253, _2252);
    bool _2261 = _2258 && _2255;
    float _2262 = select(_2261, _2254, _2260);
    bool _2263 = _2258 && _2256;
    bool _2264 = _2257 && _2256;
    float _2265 = _2262 * 57.2957763671875f;
    float _2266 = select(_2263, -90.0f, _2265);
    float _2267 = select(_2264, 90.0f, _2266);
    _2269 = _2267;
  } else {
    _2269 = 0.0f;
  }
  bool _2270 = (_2269 < 0.0f);
  float _2271 = _2269 + 360.0f;
  float _2272 = select(_2270, _2271, _2269);
  bool _2273 = (_2272 < -180.0f);
  if (_2273) {
    float _2275 = _2272 + 360.0f;
    _2281 = _2275;
  } else {
    bool _2277 = (_2272 > 180.0f);
    if (_2277) {
      float _2279 = _2272 + -360.0f;
      _2281 = _2279;
    } else {
      _2281 = _2272;
    }
  }
  bool _2282 = (_2281 > -67.5f);
  bool _2283 = (_2281 < 67.5f);
  bool _2284 = _2282 && _2283;
  if (_2284) {
    float _2286 = _2281 + 67.5f;
    float _2287 = _2286 * 0.029629629105329514f;
    int _2288 = int(_2287);
    float _2289 = float((int)(_2288));
    float _2290 = _2287 - _2289;
    float _2291 = _2290 * _2290;
    float _2292 = _2291 * _2290;
    bool _2293 = (_2288 == 3);
    if (_2293) {
      float _2295 = _2292 * 0.1666666716337204f;
      float _2296 = _2291 * 0.5f;
      float _2297 = _2290 * 0.5f;
      float _2298 = 0.1666666716337204f - _2297;
      float _2299 = _2298 + _2296;
      float _2300 = _2299 - _2295;
      _2320 = _2300;
    } else {
      bool _2302 = (_2288 == 2);
      if (_2302) {
        float _2304 = _2292 * 0.5f;
        float _2305 = 0.6666666865348816f - _2291;
        float _2306 = _2305 + _2304;
        _2320 = _2306;
      } else {
        bool _2308 = (_2288 == 1);
        if (_2308) {
          float _2310 = _2292 * -0.5f;
          float _2311 = _2291 + _2290;
          float _2312 = _2311 * 0.5f;
          float _2313 = _2310 + 0.1666666716337204f;
          float _2314 = _2313 + _2312;
          _2320 = _2314;
        } else {
          bool _2316 = (_2288 == 0);
          float _2317 = _2292 * 0.1666666716337204f;
          float _2318 = select(_2316, _2317, 0.0f);
          _2320 = _2318;
        }
      }
    }
  } else {
    _2320 = 0.0f;
  }
  float _2321 = 0.029999999329447746f - _2238;
  float _2322 = _2196 * 0.27000001072883606f;
  float _2323 = _2322 * _2321;
  float _2324 = _2323 * _2320;
  float _2325 = _2324 + _2238;
  float _2326 = max(_2325, 0.0f);
  float _2327 = max(_2239, 0.0f);
  float _2328 = max(_2240, 0.0f);
  float _2329 = min(_2326, 9999999.0f);
  float _2330 = min(_2327, 9999999.0f);
  float _2331 = min(_2328, 9999999.0f);
  float _2332 = _2329 * 1.4514394998550415f;
  float _2333 = mad(-0.23651081323623657f, _2330, _2332);
  float _2334 = mad(-0.2149285525083542f, _2331, _2333);
  float _2335 = _2329 * -0.07655388116836548f;
  float _2336 = mad(1.1762300729751587f, _2330, _2335);
  float _2337 = mad(-0.09967593848705292f, _2331, _2336);
  float _2338 = _2329 * 0.008316130377352238f;
  float _2339 = mad(-0.006032450124621391f, _2330, _2338);
  float _2340 = mad(0.9977162480354309f, _2331, _2339);
  float _2341 = max(_2334, 0.0f);
  float _2342 = max(_2337, 0.0f);
  float _2343 = max(_2340, 0.0f);
  float _2344 = min(_2341, 65504.0f);
  float _2345 = min(_2342, 65504.0f);
  float _2346 = min(_2343, 65504.0f);
  if (!_2187) {
    float _2348 = _2344 * 0.965360164642334f;
    float _2349 = mad(0.026963282376527786f, _2345, _2348);
    float _2350 = mad(0.00016242927813436836f, _2346, _2349);
    float _2351 = _2344 * 0.00536017119884491f;
    float _2352 = mad(0.9869632720947266f, _2345, _2351);
    float _2353 = mad(0.00016242927813436836f, _2346, _2352);
    float _2354 = mad(0.026963282376527786f, _2345, _2351);
    float _2355 = mad(0.9601624011993408f, _2346, _2354);
    _2357 = _2350;
    _2358 = _2353;
    _2359 = _2355;
  } else {
    _2357 = _2344;
    _2358 = _2345;
    _2359 = _2346;
  }
  float _2360 = max(_2357, 6.103515625e-05f);
  float _2361 = log2(_2360);
  float _2362 = _2361 * 0.3010300099849701f;
  float _2363 = log2(_2168);
  float _2364 = _2363 * 0.3010300099849701f;
  bool _2365 = !(_2362 <= _2364);
  if (_2365) {
    bool _2367 = (_2362 > _2364);
    float _2368 = log2(_2170);
    float _2369 = _2368 * 0.3010300099849701f;
    bool _2370 = (_2362 < _2369);
    bool _2371 = _2367 && _2370;
    if (_2371) {
      float _2373 = _2361 - _2363;
      float _2374 = _2373 * 0.9030900001525879f;
      float _2375 = _2368 - _2363;
      float _2376 = _2375 * 0.3010300099849701f;
      float _2377 = _2374 / _2376;
      int _2378 = int(_2377);
      float _2379 = float((int)(_2378));
      float _2380 = _2377 - _2379;
      float _2382 = _7[_2378];
      int _2383 = _2378 + 1;
      float _2385 = _7[_2383];
      int _2386 = _2378 + 2;
      float _2388 = _7[_2386];
      float _2389 = _2380 * _2380;
      float _2390 = _2382 * 0.5f;
      float _2391 = mad(_2385, -1.0f, _2390);
      float _2392 = mad(_2388, 0.5f, _2391);
      float _2393 = _2385 - _2382;
      float _2394 = mad(_2385, 0.5f, _2390);
      float _2395 = dot(float3(_2389, _2380, 1.0f), float3(_2392, _2393, _2394));
      _2427 = _2395;
    } else {
      bool _2397 = (_2362 >= _2369);
      float _2398 = log2(_2172);
      float _2399 = _2398 * 0.3010300099849701f;
      bool _2400 = (_2362 < _2399);
      bool _2401 = _2397 && _2400;
      if (_2401) {
        float _2403 = _2361 - _2368;
        float _2404 = _2403 * 0.9030900001525879f;
        float _2405 = _2398 - _2368;
        float _2406 = _2405 * 0.3010300099849701f;
        float _2407 = _2404 / _2406;
        int _2408 = int(_2407);
        float _2409 = float((int)(_2408));
        float _2410 = _2407 - _2409;
        float _2412 = _8[_2408];
        int _2413 = _2408 + 1;
        float _2415 = _8[_2413];
        int _2416 = _2408 + 2;
        float _2418 = _8[_2416];
        float _2419 = _2410 * _2410;
        float _2420 = _2412 * 0.5f;
        float _2421 = mad(_2415, -1.0f, _2420);
        float _2422 = mad(_2418, 0.5f, _2421);
        float _2423 = _2415 - _2412;
        float _2424 = mad(_2415, 0.5f, _2420);
        float _2425 = dot(float3(_2419, _2410, 1.0f), float3(_2422, _2423, _2424));
        _2427 = _2425;
      } else {
        _2427 = _2042;
      }
    }
  } else {
    _2427 = _2021;
  }
  float _2428 = _2427 * 3.321928024291992f;
  float _2429 = exp2(_2428);
  float _2430 = max(_2358, 6.103515625e-05f);
  float _2431 = log2(_2430);
  float _2432 = _2431 * 0.3010300099849701f;
  bool _2433 = !(_2432 <= _2364);
  if (_2433) {
    bool _2435 = (_2432 > _2364);
    float _2436 = log2(_2170);
    float _2437 = _2436 * 0.3010300099849701f;
    bool _2438 = (_2432 < _2437);
    bool _2439 = _2435 && _2438;
    if (_2439) {
      float _2441 = _2431 - _2363;
      float _2442 = _2441 * 0.9030900001525879f;
      float _2443 = _2436 - _2363;
      float _2444 = _2443 * 0.3010300099849701f;
      float _2445 = _2442 / _2444;
      int _2446 = int(_2445);
      float _2447 = float((int)(_2446));
      float _2448 = _2445 - _2447;
      float _2450 = _7[_2446];
      int _2451 = _2446 + 1;
      float _2453 = _7[_2451];
      int _2454 = _2446 + 2;
      float _2456 = _7[_2454];
      float _2457 = _2448 * _2448;
      float _2458 = _2450 * 0.5f;
      float _2459 = mad(_2453, -1.0f, _2458);
      float _2460 = mad(_2456, 0.5f, _2459);
      float _2461 = _2453 - _2450;
      float _2462 = mad(_2453, 0.5f, _2458);
      float _2463 = dot(float3(_2457, _2448, 1.0f), float3(_2460, _2461, _2462));
      _2495 = _2463;
    } else {
      bool _2465 = (_2432 >= _2437);
      float _2466 = log2(_2172);
      float _2467 = _2466 * 0.3010300099849701f;
      bool _2468 = (_2432 < _2467);
      bool _2469 = _2465 && _2468;
      if (_2469) {
        float _2471 = _2431 - _2436;
        float _2472 = _2471 * 0.9030900001525879f;
        float _2473 = _2466 - _2436;
        float _2474 = _2473 * 0.3010300099849701f;
        float _2475 = _2472 / _2474;
        int _2476 = int(_2475);
        float _2477 = float((int)(_2476));
        float _2478 = _2475 - _2477;
        float _2480 = _8[_2476];
        int _2481 = _2476 + 1;
        float _2483 = _8[_2481];
        int _2484 = _2476 + 2;
        float _2486 = _8[_2484];
        float _2487 = _2478 * _2478;
        float _2488 = _2480 * 0.5f;
        float _2489 = mad(_2483, -1.0f, _2488);
        float _2490 = mad(_2486, 0.5f, _2489);
        float _2491 = _2483 - _2480;
        float _2492 = mad(_2483, 0.5f, _2488);
        float _2493 = dot(float3(_2487, _2478, 1.0f), float3(_2490, _2491, _2492));
        _2495 = _2493;
      } else {
        _2495 = _2042;
      }
    }
  } else {
    _2495 = _2021;
  }
  float _2496 = _2495 * 3.321928024291992f;
  float _2497 = exp2(_2496);
  float _2498 = max(_2359, 6.103515625e-05f);
  float _2499 = log2(_2498);
  float _2500 = _2499 * 0.3010300099849701f;
  bool _2501 = !(_2500 <= _2364);
  if (_2501) {
    bool _2503 = (_2500 > _2364);
    float _2504 = log2(_2170);
    float _2505 = _2504 * 0.3010300099849701f;
    bool _2506 = (_2500 < _2505);
    bool _2507 = _2503 && _2506;
    if (_2507) {
      float _2509 = _2499 - _2363;
      float _2510 = _2509 * 0.9030900001525879f;
      float _2511 = _2504 - _2363;
      float _2512 = _2511 * 0.3010300099849701f;
      float _2513 = _2510 / _2512;
      int _2514 = int(_2513);
      float _2515 = float((int)(_2514));
      float _2516 = _2513 - _2515;
      float _2518 = _7[_2514];
      int _2519 = _2514 + 1;
      float _2521 = _7[_2519];
      int _2522 = _2514 + 2;
      float _2524 = _7[_2522];
      float _2525 = _2516 * _2516;
      float _2526 = _2518 * 0.5f;
      float _2527 = mad(_2521, -1.0f, _2526);
      float _2528 = mad(_2524, 0.5f, _2527);
      float _2529 = _2521 - _2518;
      float _2530 = mad(_2521, 0.5f, _2526);
      float _2531 = dot(float3(_2525, _2516, 1.0f), float3(_2528, _2529, _2530));
      _2563 = _2531;
    } else {
      bool _2533 = (_2500 >= _2505);
      float _2534 = log2(_2172);
      float _2535 = _2534 * 0.3010300099849701f;
      bool _2536 = (_2500 < _2535);
      bool _2537 = _2533 && _2536;
      if (_2537) {
        float _2539 = _2499 - _2504;
        float _2540 = _2539 * 0.9030900001525879f;
        float _2541 = _2534 - _2504;
        float _2542 = _2541 * 0.3010300099849701f;
        float _2543 = _2540 / _2542;
        int _2544 = int(_2543);
        float _2545 = float((int)(_2544));
        float _2546 = _2543 - _2545;
        float _2548 = _8[_2544];
        int _2549 = _2544 + 1;
        float _2551 = _8[_2549];
        int _2552 = _2544 + 2;
        float _2554 = _8[_2552];
        float _2555 = _2546 * _2546;
        float _2556 = _2548 * 0.5f;
        float _2557 = mad(_2551, -1.0f, _2556);
        float _2558 = mad(_2554, 0.5f, _2557);
        float _2559 = _2551 - _2548;
        float _2560 = mad(_2551, 0.5f, _2556);
        float _2561 = dot(float3(_2555, _2546, 1.0f), float3(_2558, _2559, _2560));
        _2563 = _2561;
      } else {
        _2563 = _2042;
      }
    }
  } else {
    _2563 = _2021;
  }
  float _2564 = _2563 * 3.321928024291992f;
  float _2565 = exp2(_2564);
  float _2566 = _2429 - COM_128.STonemappingACES2019_176;
  float _2567 = _2497 - COM_128.STonemappingACES2019_176;
  float _2568 = _2565 - COM_128.STonemappingACES2019_176;
  float _2569 = COM_128.STonemappingACES2019_184 - COM_128.STonemappingACES2019_176;
  float _2570 = _2566 / _2569;
  float _2571 = _2567 / _2569;
  float _2572 = _2568 / _2569;
  float _2573 = _2570 * 0.6624541282653809f;
  float _2574 = mad(0.13400420546531677f, _2571, _2573);
  float _2575 = mad(0.15618768334388733f, _2572, _2574);
  float _2576 = _2570 * 0.2722287178039551f;
  float _2577 = mad(0.6740816831588745f, _2571, _2576);
  float _2578 = mad(0.05368952080607414f, _2572, _2577);
  float _2579 = _2570 * -0.005574659910053015f;
  float _2580 = mad(0.004060729872435331f, _2571, _2579);
  float _2581 = mad(1.0103390216827393f, _2572, _2580);
  bool _2584 = (COM_128.STonemappingACES2019_192 == 1);
  if (_2584) {
    uint _2588 = (int)(COM_128.STonemappingACES2019_188) + -1u;
    bool _2589 = ((uint)_2588 < (uint)3);
    if (_2589) {
      float _2591 = dot(float3(_2575, _2578, _2581), float3(1.0f, 1.0f, 1.0f));
      bool _2592 = (_2591 == 0.0f);
      float _2593 = select(_2592, 1.000000013351432e-10f, _2591);
      float _2594 = _2575 / _2593;
      float _2595 = _2578 / _2593;
      float _2596 = max(_2578, 0.0f);
      float _2597 = min(_2596, 9999999.0f);
      float _2598 = log2(_2597);
      float _2599 = _2598 * 0.9811000227928162f;
      float _2600 = exp2(_2599);
      float _2601 = _2600 * _2594;
      float _2602 = max(_2595, 1.000000013351432e-10f);
      float _2603 = _2601 / _2602;
      float _2604 = 1.0f - _2594;
      float _2605 = _2604 - _2595;
      float _2606 = _2600 * _2605;
      float _2607 = _2606 / _2602;
      _2609 = _2603;
      _2610 = _2600;
      _2611 = _2607;
    } else {
      _2609 = _2575;
      _2610 = _2578;
      _2611 = _2581;
    }
  } else {
    _2609 = _2575;
    _2610 = _2578;
    _2611 = _2581;
  }
  float _2615 = COM_128.STonemappingACES2019_144.Chromaticities_024.x / COM_128.STonemappingACES2019_144.Chromaticities_024.y;
  float _2616 = 1.0f - COM_128.STonemappingACES2019_144.Chromaticities_024.x;
  float _2617 = _2616 - COM_128.STonemappingACES2019_144.Chromaticities_024.y;
  float _2622 = COM_128.STonemappingACES2019_144.Chromaticities_016.y - COM_128.STonemappingACES2019_144.Chromaticities_008.y;
  float _2623 = _2622 * COM_128.STonemappingACES2019_144.Chromaticities_000.x;
  float _2626 = COM_128.STonemappingACES2019_144.Chromaticities_008.y - COM_128.STonemappingACES2019_144.Chromaticities_000.y;
  float _2627 = _2626 * COM_128.STonemappingACES2019_144.Chromaticities_016.x;
  float _2628 = _2627 + _2623;
  float _2630 = COM_128.STonemappingACES2019_144.Chromaticities_000.y - COM_128.STonemappingACES2019_144.Chromaticities_016.y;
  float _2631 = _2630 * COM_128.STonemappingACES2019_144.Chromaticities_008.x;
  float _2632 = _2628 + _2631;
  float _2633 = _2622 * _2615;
  float _2634 = COM_128.STonemappingACES2019_144.Chromaticities_016.y + -1.0f;
  float _2635 = _2617 + COM_128.STonemappingACES2019_144.Chromaticities_024.x;
  float _2636 = _2635 / COM_128.STonemappingACES2019_144.Chromaticities_024.y;
  float _2637 = COM_128.STonemappingACES2019_144.Chromaticities_016.y * _2636;
  float _2638 = _2634 + _2637;
  float _2639 = _2638 * COM_128.STonemappingACES2019_144.Chromaticities_008.x;
  float _2640 = _2633 - _2639;
  float _2641 = COM_128.STonemappingACES2019_144.Chromaticities_008.y + -1.0f;
  float _2642 = COM_128.STonemappingACES2019_144.Chromaticities_008.y * _2636;
  float _2643 = _2641 + _2642;
  float _2644 = _2643 * COM_128.STonemappingACES2019_144.Chromaticities_016.x;
  float _2645 = _2640 + _2644;
  float _2646 = _2645 / _2632;
  float _2647 = _2630 * _2615;
  float _2648 = _2638 * COM_128.STonemappingACES2019_144.Chromaticities_000.x;
  float _2649 = _2648 + _2647;
  float _2650 = COM_128.STonemappingACES2019_144.Chromaticities_000.y + -1.0f;
  float _2651 = COM_128.STonemappingACES2019_144.Chromaticities_000.y * _2636;
  float _2652 = _2650 + _2651;
  float _2653 = _2652 * COM_128.STonemappingACES2019_144.Chromaticities_016.x;
  float _2654 = _2649 - _2653;
  float _2655 = _2654 / _2632;
  float _2656 = _2626 * _2615;
  float _2657 = _2643 * COM_128.STonemappingACES2019_144.Chromaticities_000.x;
  float _2658 = _2656 - _2657;
  float _2659 = _2652 * COM_128.STonemappingACES2019_144.Chromaticities_008.x;
  float _2660 = _2658 + _2659;
  float _2661 = _2660 / _2632;
  float _2662 = COM_128.STonemappingACES2019_144.Chromaticities_000.x * _2646;
  float _2663 = COM_128.STonemappingACES2019_144.Chromaticities_000.y * _2646;
  float _2664 = 1.0f - COM_128.STonemappingACES2019_144.Chromaticities_000.x;
  float _2665 = _2664 - COM_128.STonemappingACES2019_144.Chromaticities_000.y;
  float _2666 = _2665 * _2646;
  float _2667 = COM_128.STonemappingACES2019_144.Chromaticities_008.x * _2655;
  float _2668 = COM_128.STonemappingACES2019_144.Chromaticities_008.y * _2655;
  float _2669 = 1.0f - COM_128.STonemappingACES2019_144.Chromaticities_008.x;
  float _2670 = _2669 - COM_128.STonemappingACES2019_144.Chromaticities_008.y;
  float _2671 = _2670 * _2655;
  float _2672 = COM_128.STonemappingACES2019_144.Chromaticities_016.x * _2661;
  float _2673 = COM_128.STonemappingACES2019_144.Chromaticities_016.y * _2661;
  float _2674 = 1.0f - COM_128.STonemappingACES2019_144.Chromaticities_016.x;
  float _2675 = _2674 - COM_128.STonemappingACES2019_144.Chromaticities_016.y;
  float _2676 = _2675 * _2661;
  float _2677 = _2676 * _2668;
  float _2678 = _2673 * _2671;
  float _2679 = _2677 - _2678;
  float _2680 = _2679 * _2662;
  float _2681 = _2676 * _2663;
  float _2682 = _2673 * _2666;
  float _2683 = _2681 - _2682;
  float _2684 = _2683 * _2667;
  float _2685 = _2671 * _2663;
  float _2686 = _2668 * _2666;
  float _2687 = _2685 - _2686;
  float _2688 = _2687 * _2672;
  float _2689 = _2688 - _2684;
  float _2690 = _2689 + _2680;
  float _2691 = 1.0f / _2690;
  float _2692 = _2676 * _2667;
  float _2693 = _2672 * _2671;
  float _2694 = _2692 - _2693;
  float _2695 = _2691 * _2694;
  float _2696 = -0.0f - _2695;
  float _2697 = _2673 * _2667;
  float _2698 = _2672 * _2668;
  float _2699 = _2697 - _2698;
  float _2700 = _2699 * _2691;
  float _2701 = _2676 * _2662;
  float _2702 = _2672 * _2666;
  float _2703 = _2701 - _2702;
  float _2704 = _2703 * _2691;
  float _2705 = _2673 * _2662;
  float _2706 = _2672 * _2663;
  float _2707 = _2705 - _2706;
  float _2708 = _2691 * _2707;
  float _2709 = -0.0f - _2708;
  float _2710 = _2671 * _2662;
  float _2711 = _2666 * _2667;
  float _2712 = _2710 - _2711;
  float _2713 = _2691 * _2712;
  float _2714 = -0.0f - _2713;
  float _2715 = _2668 * _2662;
  float _2716 = _2667 * _2663;
  float _2717 = _2715 - _2716;
  float _2718 = _2691 * _2717;
  float _2719 = _2691 * _2609;
  float _2720 = _2719 * _2679;
  float _2721 = mad(_2696, _2610, _2720);
  float _2722 = mad(_2700, _2611, _2721);
  float _2723 = _2719 * _2683;
  float _2724 = -0.0f - _2723;
  float _2725 = mad(_2704, _2610, _2724);
  float _2726 = mad(_2709, _2611, _2725);
  float _2727 = _2719 * _2687;
  float _2728 = mad(_2714, _2610, _2727);
  float _2729 = mad(_2718, _2611, _2728);
  float _2730 = max(_2722, 0.0f);
  float _2731 = max(_2726, 0.0f);
  float _2732 = max(_2729, 0.0f);
  float _2733 = min(_2730, 1.0f);
  float _2734 = min(_2731, 1.0f);
  float _2735 = min(_2732, 1.0f);
  float _2736 = _2662 * _2733;
  float _2737 = mad(_2667, _2734, _2736);
  float _2738 = mad(_2672, _2735, _2737);
  float _2739 = _2663 * _2733;
  float _2740 = mad(_2668, _2734, _2739);
  float _2741 = mad(_2673, _2735, _2740);
  float _2742 = _2666 * _2733;
  float _2743 = mad(_2671, _2734, _2742);
  float _2744 = mad(_2676, _2735, _2743);
  bool _2746 = (COM_128.STonemappingACES2019_200 == 0);
  if (_2746) {
    bool _2749 = (COM_128.STonemappingACES2019_212 == 1);
    if (_2749) {
      bool _2751 = !(COM_128.STonemappingACES2019_112.Chromaticities_024.x == 0.3216800093650818f);
      bool _2752 = !(COM_128.STonemappingACES2019_112.Chromaticities_024.y == 0.3376699984073639f);
      bool _2753 = _2751 && _2752;
      if (_2753) {
        float _2755 = max(COM_128.STonemappingACES2019_112.Chromaticities_024.y, 1.000000013351432e-10f);
        float _2756 = COM_128.STonemappingACES2019_112.Chromaticities_024.x / _2755;
        float _2757 = _1889 / _2755;
        float _2758 = _2756 * 0.8950999975204468f;
        float _2759 = _2758 + -0.7501999735832214f;
        float _2760 = mad(0.03889999911189079f, _2757, _2759);
        float _2761 = _2756 * 0.266400009393692f;
        float _2762 = _2761 + 1.7135000228881836f;
        float _2763 = mad(-0.06849999725818634f, _2757, _2762);
        float _2764 = _2756 * 0.16140000522136688f;
        float _2765 = 0.03669999912381172f - _2764;
        float _2766 = mad(1.0296000242233276f, _2757, _2765);
        float _2767 = _2763 * 0.4679272472858429f;
        float _2768 = _2766 * 1.081946849822998f;
        float _2769 = _2738 * 6.232202529907227f;
        float _2770 = _2769 * _2760;
        float _2771 = mad(-0.0f, _2741, _2770);
        float _2772 = mad(-0.0f, _2744, _2771);
        float _2773 = mad(_2767, _2741, -0.0f);
        float _2774 = mad(-0.0f, _2744, _2773);
        float _2775 = mad(_2768, _2744, -0.0f);
        _2803 = _2772;
        _2804 = _2774;
        _2805 = _2775;
      } else {
        _2803 = _2738;
        _2804 = _2741;
        _2805 = _2744;
      }
    } else {
      bool _2777 = !(COM_128.STonemappingACES2019_112.Chromaticities_024.x == 0.3127000033855438f);
      bool _2778 = !(COM_128.STonemappingACES2019_112.Chromaticities_024.y == 0.32899999618530273f);
      bool _2779 = _2777 && _2778;
      if (_2779) {
        float _2781 = max(COM_128.STonemappingACES2019_112.Chromaticities_024.y, 1.000000013351432e-10f);
        float _2782 = COM_128.STonemappingACES2019_112.Chromaticities_024.x / _2781;
        float _2783 = _1889 / _2781;
        float _2784 = _2782 * 0.8950999975204468f;
        float _2785 = _2784 + -0.7501999735832214f;
        float _2786 = mad(0.03889999911189079f, _2783, _2785);
        float _2787 = _2782 * 0.266400009393692f;
        float _2788 = _2787 + 1.7135000228881836f;
        float _2789 = mad(-0.06849999725818634f, _2783, _2788);
        float _2790 = _2782 * 0.16140000522136688f;
        float _2791 = 0.03669999912381172f - _2790;
        float _2792 = mad(1.0296000242233276f, _2783, _2791);
        float _2793 = _2789 * 0.46943071484565735f;
        float _2794 = _2792 * 0.992597758769989f;
        float _2795 = _2738 * 6.1815900802612305f;
        float _2796 = _2795 * _2786;
        float _2797 = mad(-0.0f, _2741, _2796);
        float _2798 = mad(-0.0f, _2744, _2797);
        float _2799 = mad(_2793, _2741, -0.0f);
        float _2800 = mad(-0.0f, _2744, _2799);
        float _2801 = mad(_2794, _2744, -0.0f);
        _2803 = _2798;
        _2804 = _2800;
        _2805 = _2801;
      } else {
        _2803 = _2738;
        _2804 = _2741;
        _2805 = _2744;
      }
    }
  } else {
    _2803 = _2738;
    _2804 = _2741;
    _2805 = _2744;
  }
  float _2806 = _1964 * _2803;
  float _2807 = mad(_1969, _2804, _2806);
  float _2808 = mad(_1973, _2805, _2807);
  float _2809 = _1963 * _1955;
  float _2810 = _2809 * _2803;
  float _2811 = -0.0f - _2810;
  float _2812 = mad(_1977, _2804, _2811);
  float _2813 = mad(_1982, _2805, _2812);
  float _2814 = _1983 * _2803;
  float _2815 = mad(_1988, _2804, _2814);
  float _2816 = mad(_1992, _2805, _2815);
  bool _2817 = (COM_128.STonemappingACES2019_200 == 1);
  if (_2817) {
    bool _2819 = (COM_128.STonemappingACES2019_112.Chromaticities_024.x == 0.3127000033855438f);
    bool _2820 = (COM_128.STonemappingACES2019_112.Chromaticities_024.y == 0.32899999618530273f);
    bool _2821 = _2819 && _2820;
    if (!_2821) {
      bool _2823 = (COM_128.STonemappingACES2019_112.Chromaticities_024.x == 0.3140000104904175f);
      bool _2824 = (COM_128.STonemappingACES2019_112.Chromaticities_024.y == 0.35100001096725464f);
      bool _2825 = _2823 && _2824;
      if (_2825) {
        float _2827 = 1.0f - _2808;
        float _2828 = _2827 * 2.0f;
        bool _2829 = (_2828 < 0.0f);
        if (_2829) {
          float _2831 = _2827 * 0.6719999313354492f;
          float _2832 = _2831 + -0.9179999828338623f;
          float _2833 = -0.0f - _2832;
          _2843 = _2833;
        } else {
          bool _2835 = (_2828 > 1.0f);
          if (!_2835) {
            float _2837 = _2827 * 0.1640000343322754f;
            float _2838 = _2837 + 0.3359999656677246f;
            float _2839 = _2838 * _2828;
            float _2840 = _2839 + -0.9179999828338623f;
            float _2841 = -0.0f - _2840;
            _2843 = _2841;
          } else {
            _2843 = _2808;
          }
        }
        float _2844 = 1.0f - _2813;
        float _2845 = _2844 * 2.0f;
        bool _2846 = (_2845 < 0.0f);
        if (_2846) {
          float _2848 = _2844 * 0.6719999313354492f;
          float _2849 = _2848 + -0.9179999828338623f;
          float _2850 = -0.0f - _2849;
          _2860 = _2850;
        } else {
          bool _2852 = (_2845 > 1.0f);
          if (!_2852) {
            float _2854 = _2844 * 0.1640000343322754f;
            float _2855 = _2854 + 0.3359999656677246f;
            float _2856 = _2855 * _2845;
            float _2857 = _2856 + -0.9179999828338623f;
            float _2858 = -0.0f - _2857;
            _2860 = _2858;
          } else {
            _2860 = _2813;
          }
        }
        float _2861 = 1.0f - _2816;
        float _2862 = _2861 * 2.0f;
        bool _2863 = (_2862 < 0.0f);
        if (_2863) {
          float _2865 = _2861 * 0.6719999313354492f;
          float _2866 = _2865 + -0.9179999828338623f;
          float _2867 = -0.0f - _2866;
          _2877 = _2843;
          _2878 = _2860;
          _2879 = _2867;
          _2880 = 0.9599999785423279f;
        } else {
          bool _2869 = (_2862 > 1.0f);
          if (!_2869) {
            float _2871 = _2861 * 0.1640000343322754f;
            float _2872 = _2871 + 0.3359999656677246f;
            float _2873 = _2872 * _2862;
            float _2874 = _2873 + -0.9179999828338623f;
            float _2875 = -0.0f - _2874;
            _2877 = _2843;
            _2878 = _2860;
            _2879 = _2875;
            _2880 = 0.9599999785423279f;
          } else {
            _2877 = _2843;
            _2878 = _2860;
            _2879 = _2816;
            _2880 = 0.9599999785423279f;
          }
        }
      } else {
        _2877 = _2808;
        _2878 = _2813;
        _2879 = _2816;
        _2880 = 1.0f;
      }
    } else {
      _2877 = _2808;
      _2878 = _2813;
      _2879 = _2816;
      _2880 = 0.9636200070381165f;
    }
    float _2881 = _2880 * _2877;
    float _2882 = _2880 * _2878;
    float _2883 = _2880 * _2879;
    _2885 = _2881;
    _2886 = _2882;
    _2887 = _2883;
  } else {
    _2885 = _2808;
    _2886 = _2813;
    _2887 = _2816;
  }
  float _2888 = max(_2885, 0.0f);
  float _2889 = max(_2886, 0.0f);
  float _2890 = max(_2887, 0.0f);
  float _2891 = min(_2888, 9999999.0f);
  float _2892 = min(_2889, 9999999.0f);
  float _2893 = min(_2890, 9999999.0f);
  bool _2896 = (COM_128.STonemappingACES2019_188 == 0);
  if (_2896) {
    bool _2899 = (COM_128.STonemappingACES2019_196 == 1);
    if (_2899) {
      float _2901 = COM_128.STonemappingACES2019_184 * _2891;
      float _2902 = COM_128.STonemappingACES2019_184 * _2892;
      float _2903 = COM_128.STonemappingACES2019_184 * _2893;
      float _2904 = max(_2901, 0.0f);
      float _2905 = max(_2902, 0.0f);
      float _2906 = max(_2903, 0.0f);
      float _2907 = min(_2904, 9999999.0f);
      float _2908 = min(_2905, 9999999.0f);
      float _2909 = min(_2906, 9999999.0f);
      float _2910 = _2907 * 9.999999747378752e-05f;
      float _2911 = _2908 * 9.999999747378752e-05f;
      float _2912 = _2909 * 9.999999747378752e-05f;
      float _2913 = abs(_2910);
      float _2914 = abs(_2911);
      float _2915 = abs(_2912);
      float _2916 = log2(_2913);
      float _2917 = log2(_2914);
      float _2918 = log2(_2915);
      float _2919 = _2916 * 0.1593017578125f;
      float _2920 = _2917 * 0.1593017578125f;
      float _2921 = _2918 * 0.1593017578125f;
      float _2922 = exp2(_2919);
      float _2923 = exp2(_2920);
      float _2924 = exp2(_2921);
      float _2925 = _2922 * 18.8515625f;
      float _2926 = _2923 * 18.8515625f;
      float _2927 = _2924 * 18.8515625f;
      float _2928 = _2925 + 0.8359375f;
      float _2929 = _2926 + 0.8359375f;
      float _2930 = _2927 + 0.8359375f;
      float _2931 = _2922 * 18.6875f;
      float _2932 = _2923 * 18.6875f;
      float _2933 = _2924 * 18.6875f;
      float _2934 = _2931 + 1.0f;
      float _2935 = _2932 + 1.0f;
      float _2936 = _2933 + 1.0f;
      float _2937 = _2928 / _2934;
      float _2938 = _2929 / _2935;
      float _2939 = _2930 / _2936;
      float _2940 = abs(_2937);
      float _2941 = abs(_2938);
      float _2942 = abs(_2939);
      float _2943 = log2(_2940);
      float _2944 = log2(_2941);
      float _2945 = log2(_2942);
      float _2946 = _2943 * 78.84375f;
      float _2947 = _2944 * 78.84375f;
      float _2948 = _2945 * 78.84375f;
      float _2949 = exp2(_2946);
      float _2950 = exp2(_2947);
      float _2951 = exp2(_2948);
      _3266 = _2949;
      _3267 = _2950;
      _3268 = _2951;
    } else {
      float _2953 = _2569 * _2891;
      float _2954 = _2569 * _2892;
      float _2955 = _2569 * _2893;
      float _2956 = _2953 + COM_128.STonemappingACES2019_176;
      float _2957 = _2954 + COM_128.STonemappingACES2019_176;
      float _2958 = _2955 + COM_128.STonemappingACES2019_176;
      float _2959 = _2956 * 9.999999747378752e-05f;
      float _2960 = _2957 * 9.999999747378752e-05f;
      float _2961 = _2958 * 9.999999747378752e-05f;
      float _2962 = abs(_2959);
      float _2963 = abs(_2960);
      float _2964 = abs(_2961);
      float _2965 = log2(_2962);
      float _2966 = log2(_2963);
      float _2967 = log2(_2964);
      float _2968 = _2965 * 0.1593017578125f;
      float _2969 = _2966 * 0.1593017578125f;
      float _2970 = _2967 * 0.1593017578125f;
      float _2971 = exp2(_2968);
      float _2972 = exp2(_2969);
      float _2973 = exp2(_2970);
      float _2974 = _2971 * 18.8515625f;
      float _2975 = _2972 * 18.8515625f;
      float _2976 = _2973 * 18.8515625f;
      float _2977 = _2974 + 0.8359375f;
      float _2978 = _2975 + 0.8359375f;
      float _2979 = _2976 + 0.8359375f;
      float _2980 = _2971 * 18.6875f;
      float _2981 = _2972 * 18.6875f;
      float _2982 = _2973 * 18.6875f;
      float _2983 = _2980 + 1.0f;
      float _2984 = _2981 + 1.0f;
      float _2985 = _2982 + 1.0f;
      float _2986 = _2977 / _2983;
      float _2987 = _2978 / _2984;
      float _2988 = _2979 / _2985;
      float _2989 = abs(_2986);
      float _2990 = abs(_2987);
      float _2991 = abs(_2988);
      float _2992 = log2(_2989);
      float _2993 = log2(_2990);
      float _2994 = log2(_2991);
      float _2995 = _2992 * 78.84375f;
      float _2996 = _2993 * 78.84375f;
      float _2997 = _2994 * 78.84375f;
      float _2998 = exp2(_2995);
      float _2999 = exp2(_2996);
      float _3000 = exp2(_2997);
      _3266 = _2998;
      _3267 = _2999;
      _3268 = _3000;
    }
  } else {
    bool _3002 = (COM_128.STonemappingACES2019_188 == 1);
    if (_3002) {
      float _3004 = log2(0.0f);
      float _3005 = _3004 * 0.4166666567325592f;
      float _3006 = exp2(_3005);
      float _3007 = 1.0f - _3006;
      float _3008 = log2(_3007);
      float _3009 = _3008 * 2.4000000953674316f;
      float _3010 = exp2(_3009);
      float _3011 = _3006 / _3007;
      float _3012 = _2891 / _3010;
      float _3013 = _2892 / _3010;
      float _3014 = _2893 / _3010;
      float _3015 = max(_3012, 0.0f);
      float _3016 = max(_3013, 0.0f);
      float _3017 = max(_3014, 0.0f);
      float _3018 = log2(_3015);
      float _3019 = log2(_3016);
      float _3020 = log2(_3017);
      float _3021 = _3018 * 0.4166666567325592f;
      float _3022 = _3019 * 0.4166666567325592f;
      float _3023 = _3020 * 0.4166666567325592f;
      float _3024 = exp2(_3021);
      float _3025 = exp2(_3022);
      float _3026 = exp2(_3023);
      float _3027 = _3024 - _3011;
      float _3028 = _3025 - _3011;
      float _3029 = _3026 - _3011;
      _3266 = _3027;
      _3267 = _3028;
      _3268 = _3029;
    } else {
      bool _3031 = (COM_128.STonemappingACES2019_188 == 2);
      if (_3031) {
        bool _3033 = !(_2891 >= 0.03928571194410324f);
        if (!_3033) {
          float _3035 = _2891 + 0.054999999701976776f;
          float _3036 = _3035 * 0.9478673338890076f;
          float _3037 = log2(_3036);
          float _3038 = _3037 * 2.4000000953674316f;
          float _3039 = exp2(_3038);
          _3043 = _3039;
        } else {
          float _3041 = _2891 * 0.07738011330366135f;
          _3043 = _3041;
        }
        bool _3044 = !(_2892 >= 0.03928571194410324f);
        if (!_3044) {
          float _3046 = _2892 + 0.054999999701976776f;
          float _3047 = _3046 * 0.9478673338890076f;
          float _3048 = log2(_3047);
          float _3049 = _3048 * 2.4000000953674316f;
          float _3050 = exp2(_3049);
          _3054 = _3050;
        } else {
          float _3052 = _2892 * 0.07738011330366135f;
          _3054 = _3052;
        }
        bool _3055 = !(_2893 >= 0.03928571194410324f);
        if (!_3055) {
          float _3057 = _2893 + 0.054999999701976776f;
          float _3058 = _3057 * 0.9478673338890076f;
          float _3059 = log2(_3058);
          float _3060 = _3059 * 2.4000000953674316f;
          float _3061 = exp2(_3060);
          _3266 = _3043;
          _3267 = _3054;
          _3268 = _3061;
        } else {
          float _3063 = _2893 * 0.07738011330366135f;
          _3266 = _3043;
          _3267 = _3054;
          _3268 = _3063;
        }
      } else {
        bool _3065 = (COM_128.STonemappingACES2019_188 == 3);
        if (_3065) {
          float _3067 = log2(_2891);
          float _3068 = log2(_2892);
          float _3069 = log2(_2893);
          float _3070 = _3067 * 0.38461539149284363f;
          float _3071 = _3068 * 0.38461539149284363f;
          float _3072 = _3069 * 0.38461539149284363f;
          float _3073 = exp2(_3070);
          float _3074 = exp2(_3071);
          float _3075 = exp2(_3072);
          _3266 = _3073;
          _3267 = _3074;
          _3268 = _3075;
        } else {
          bool _3077 = (COM_128.STonemappingACES2019_188 == 4);
          if (_3077) {
            float _3079 = _2569 * _2891;
            float _3080 = _2569 * _2892;
            float _3081 = _2569 * _2893;
            float _3082 = _3079 + COM_128.STonemappingACES2019_176;
            float _3083 = _3080 + COM_128.STonemappingACES2019_176;
            float _3084 = _3081 + COM_128.STonemappingACES2019_176;
            _3266 = _3082;
            _3267 = _3083;
            _3268 = _3084;
          } else {
            bool _3086 = (COM_128.STonemappingACES2019_188 == 5);
            if (_3086) {
              bool _3089 = (COM_128.STonemappingACES2019_196 == 1);
              if (_3089) {
                float _3091 = COM_128.STonemappingACES2019_184 * _2891;
                float _3092 = COM_128.STonemappingACES2019_184 * _2892;
                float _3093 = COM_128.STonemappingACES2019_184 * _2893;
                float _3094 = max(_3091, 0.0f);
                float _3095 = max(_3092, 0.0f);
                float _3096 = max(_3093, 0.0f);
                float _3097 = min(_3094, 9999999.0f);
                float _3098 = min(_3095, 9999999.0f);
                float _3099 = min(_3096, 9999999.0f);
                float _3100 = _3097 * 9.999999747378752e-05f;
                float _3101 = _3098 * 9.999999747378752e-05f;
                float _3102 = _3099 * 9.999999747378752e-05f;
                float _3103 = abs(_3100);
                float _3104 = abs(_3101);
                float _3105 = abs(_3102);
                float _3106 = log2(_3103);
                float _3107 = log2(_3104);
                float _3108 = log2(_3105);
                float _3109 = _3106 * 0.1593017578125f;
                float _3110 = _3107 * 0.1593017578125f;
                float _3111 = _3108 * 0.1593017578125f;
                float _3112 = exp2(_3109);
                float _3113 = exp2(_3110);
                float _3114 = exp2(_3111);
                float _3115 = _3112 * 18.8515625f;
                float _3116 = _3113 * 18.8515625f;
                float _3117 = _3114 * 18.8515625f;
                float _3118 = _3115 + 0.8359375f;
                float _3119 = _3116 + 0.8359375f;
                float _3120 = _3117 + 0.8359375f;
                float _3121 = _3112 * 18.6875f;
                float _3122 = _3113 * 18.6875f;
                float _3123 = _3114 * 18.6875f;
                float _3124 = _3121 + 1.0f;
                float _3125 = _3122 + 1.0f;
                float _3126 = _3123 + 1.0f;
                float _3127 = _3118 / _3124;
                float _3128 = _3119 / _3125;
                float _3129 = _3120 / _3126;
                _3168 = _3127;
                _3169 = _3128;
                _3170 = _3129;
              } else {
                float _3131 = _2569 * _2891;
                float _3132 = _2569 * _2892;
                float _3133 = _2569 * _2893;
                float _3134 = _3131 + COM_128.STonemappingACES2019_176;
                float _3135 = _3132 + COM_128.STonemappingACES2019_176;
                float _3136 = _3133 + COM_128.STonemappingACES2019_176;
                float _3137 = _3134 * 9.999999747378752e-05f;
                float _3138 = _3135 * 9.999999747378752e-05f;
                float _3139 = _3136 * 9.999999747378752e-05f;
                float _3140 = abs(_3137);
                float _3141 = abs(_3138);
                float _3142 = abs(_3139);
                float _3143 = log2(_3140);
                float _3144 = log2(_3141);
                float _3145 = log2(_3142);
                float _3146 = _3143 * 0.1593017578125f;
                float _3147 = _3144 * 0.1593017578125f;
                float _3148 = _3145 * 0.1593017578125f;
                float _3149 = exp2(_3146);
                float _3150 = exp2(_3147);
                float _3151 = exp2(_3148);
                float _3152 = _3149 * 18.8515625f;
                float _3153 = _3150 * 18.8515625f;
                float _3154 = _3151 * 18.8515625f;
                float _3155 = _3152 + 0.8359375f;
                float _3156 = _3153 + 0.8359375f;
                float _3157 = _3154 + 0.8359375f;
                float _3158 = _3149 * 18.6875f;
                float _3159 = _3150 * 18.6875f;
                float _3160 = _3151 * 18.6875f;
                float _3161 = _3158 + 1.0f;
                float _3162 = _3159 + 1.0f;
                float _3163 = _3160 + 1.0f;
                float _3164 = _3155 / _3161;
                float _3165 = _3156 / _3162;
                float _3166 = _3157 / _3163;
                _3168 = _3164;
                _3169 = _3165;
                _3170 = _3166;
              }
              float _3171 = abs(_3168);
              float _3172 = abs(_3169);
              float _3173 = abs(_3170);
              float _3174 = log2(_3171);
              float _3175 = log2(_3172);
              float _3176 = log2(_3173);
              float _3177 = _3174 * 78.84375f;
              float _3178 = _3175 * 78.84375f;
              float _3179 = _3176 * 78.84375f;
              float _3180 = exp2(_3177);
              float _3181 = exp2(_3178);
              float _3182 = exp2(_3179);
              float _3183 = log2(_3180);
              float _3184 = log2(_3181);
              float _3185 = log2(_3182);
              float _3186 = _3183 * 0.012683313339948654f;
              float _3187 = _3184 * 0.012683313339948654f;
              float _3188 = _3185 * 0.012683313339948654f;
              float _3189 = exp2(_3186);
              float _3190 = exp2(_3187);
              float _3191 = exp2(_3188);
              float _3192 = _3189 + -0.8359375f;
              float _3193 = _3190 + -0.8359375f;
              float _3194 = _3191 + -0.8359375f;
              float _3195 = max(0.0f, _3192);
              float _3196 = max(0.0f, _3193);
              float _3197 = max(0.0f, _3194);
              float _3198 = _3189 * 18.6875f;
              float _3199 = _3190 * 18.6875f;
              float _3200 = _3191 * 18.6875f;
              float _3201 = 18.8515625f - _3198;
              float _3202 = 18.8515625f - _3199;
              float _3203 = 18.8515625f - _3200;
              float _3204 = _3195 / _3201;
              float _3205 = _3196 / _3202;
              float _3206 = _3197 / _3203;
              float _3207 = abs(_3204);
              float _3208 = abs(_3205);
              float _3209 = abs(_3206);
              float _3210 = log2(_3207);
              float _3211 = log2(_3208);
              float _3212 = log2(_3209);
              float _3213 = _3210 * 6.277394771575928f;
              float _3214 = _3211 * 6.277394771575928f;
              float _3215 = _3212 * 6.277394771575928f;
              float _3216 = exp2(_3213);
              float _3217 = exp2(_3214);
              float _3218 = exp2(_3215);
              float _3219 = _3216 * 2627.0f;
              float _3220 = _3217 * 6779.99951171875f;
              float _3221 = _3220 + _3219;
              float _3222 = _3218 * 593.0f;
              float _3223 = _3221 + _3222;
              bool _3224 = (_3223 > 0.0f);
              float _3225 = _3223 * 0.0010000000474974513f;
              float _3226 = log2(_3225);
              float _3227 = _3226 * -0.16666670143604279f;
              float _3228 = exp2(_3227);
              float _3229 = _3216 * 10.0f;
              float _3230 = _3217 * 10.0f;
              float _3231 = _3218 * 10.0f;
              float _3232 = _3229 * _3228;
              float _3233 = _3230 * _3228;
              float _3234 = _3231 * _3228;
              float _3235 = select(_3224, _3232, 0.0f);
              float _3236 = select(_3224, _3233, 0.0f);
              float _3237 = select(_3224, _3234, 0.0f);
              bool _3238 = (_3235 <= 0.0833333358168602f);
              bool _3239 = (_3236 <= 0.0833333358168602f);
              bool _3240 = (_3237 <= 0.0833333358168602f);
              float _3241 = _3235 * 3.0f;
              float _3242 = _3236 * 3.0f;
              float _3243 = _3237 * 3.0f;
              float _3244 = sqrt(_3241);
              float _3245 = sqrt(_3242);
              float _3246 = sqrt(_3243);
              float _3247 = _3235 * 12.0f;
              float _3248 = _3236 * 12.0f;
              float _3249 = _3237 * 12.0f;
              float _3250 = _3247 + -0.2846689224243164f;
              float _3251 = _3248 + -0.2846689224243164f;
              float _3252 = _3249 + -0.2846689224243164f;
              float _3253 = log2(_3250);
              float _3254 = log2(_3251);
              float _3255 = log2(_3252);
              float _3256 = _3253 * 0.12395743280649185f;
              float _3257 = _3254 * 0.12395743280649185f;
              float _3258 = _3255 * 0.12395743280649185f;
              float _3259 = _3256 + 0.5599107146263123f;
              float _3260 = _3257 + 0.5599107146263123f;
              float _3261 = _3258 + 0.5599107146263123f;
              float _3262 = select(_3238, _3244, _3259);
              float _3263 = select(_3239, _3245, _3260);
              float _3264 = select(_3240, _3246, _3261);
              _3266 = _3262;
              _3267 = _3263;
              _3268 = _3264;
            } else {
              _3266 = 0.0f;
              _3267 = 0.0f;
              _3268 = 0.0f;
            }
          }
        }
      }
    }
  }
  bool _3270 = (COM_128.STonemappingACES2019_204 == 1);
  float _3271 = _3266 * 0.8563050031661987f;
  float _3272 = _3267 * 0.8563050031661987f;
  float _3273 = _3268 * 0.8563050031661987f;
  float _3274 = _3271 + 0.06256109476089478f;
  float _3275 = _3272 + 0.06256109476089478f;
  float _3276 = _3273 + 0.06256109476089478f;
  float _3277 = select(_3270, _3274, _3266);
  float _3278 = select(_3270, _3275, _3267);
  float _3279 = select(_3270, _3276, _3268);
  float _3282 = _3277 * COM_512;
  float _3283 = _3278 * COM_512;
  float _3284 = _3279 * COM_512;
  bool _3287 = (COM_500 == 0);
  if (_3287) {
    bool _3291 = (COM_480 == 0);
    if (!_3291) {
      bool _3295 = ((COM_352[0].InputLutSettings_000) > 0.0f);
      if (_3295) {
        int _3299 = (COM_352[0].InputLutSettings_012) & 15;
        int _3300 = (uint)((int)(COM_352[0].InputLutSettings_012)) >> 4;
        int _3301 = _3300 & 15;
        bool _3302 = ((uint)_3299 < (uint)2);
        if (_3302) {
          float _3304 = max(_3282, _3283);
          float _3305 = max(_3304, _3284);
          float _3306 = max(_3305, 9.999999974752427e-07f);
          float _3307 = _3306 * 1.9047620296478271f;
          float _3308 = 5.809524059295654f - _3307;
          float _3309 = _3308 * _3306;
          float _3310 = _3309 + -0.42976200580596924f;
          float _3311 = _3310 * 0.25f;
          float _3312 = 1.0f - _3306;
          float _3313 = abs(_3312);
          bool _3314 = (_3313 < 0.5249999761581421f);
          float _3315 = saturate(_3306);
          float _3316 = select(_3314, _3311, _3315);
          float _3317 = _3316 / _3306;
          float _3318 = _3317 * _3282;
          float _3319 = _3317 * _3283;
          float _3320 = _3317 * _3284;
          _3322 = _3317;
          _3323 = _3318;
          _3324 = _3319;
          _3325 = _3320;
        } else {
          _3322 = 1.0f;
          _3323 = _3282;
          _3324 = _3283;
          _3325 = _3284;
        }
        bool _3326 = (_3299 == 0);
        if (!_3326) {
          bool _3328 = (_3299 == 1);
          if (!_3328) {
            bool _3330 = (_3299 == 2);
            if (_3330) {
              bool _3332 = (_3323 > 0.010591000318527222f);
              bool _3333 = (_3324 > 0.010591000318527222f);
              bool _3334 = (_3325 > 0.010591000318527222f);
              float _3335 = _3323 * 5.555555820465088f;
              float _3336 = _3324 * 5.555555820465088f;
              float _3337 = _3325 * 5.555555820465088f;
              float _3338 = _3335 + 0.052271999418735504f;
              float _3339 = _3336 + 0.052271999418735504f;
              float _3340 = _3337 + 0.052271999418735504f;
              float _3341 = log2(_3338);
              float _3342 = log2(_3339);
              float _3343 = log2(_3340);
              float _3344 = _3341 * 0.07441160827875137f;
              float _3345 = _3342 * 0.07441160827875137f;
              float _3346 = _3343 * 0.07441160827875137f;
              float _3347 = _3344 + 0.3855369985103607f;
              float _3348 = _3345 + 0.3855369985103607f;
              float _3349 = _3346 + 0.3855369985103607f;
              float _3350 = _3323 * 5.367654800415039f;
              float _3351 = _3324 * 5.367654800415039f;
              float _3352 = _3325 * 5.367654800415039f;
              float _3353 = _3350 + 0.09280899912118912f;
              float _3354 = _3351 + 0.09280899912118912f;
              float _3355 = _3352 + 0.09280899912118912f;
              float _3356 = select(_3332, _3347, _3353);
              float _3357 = select(_3333, _3348, _3354);
              float _3358 = select(_3334, _3349, _3355);
              _3388 = _3356;
              _3389 = _3357;
              _3390 = _3358;
            } else {
              _3388 = _3323;
              _3389 = _3324;
              _3390 = _3325;
            }
          } else {
            bool _3360 = (_3323 <= 0.0031308000907301903f);
            bool _3361 = (_3324 <= 0.0031308000907301903f);
            bool _3362 = (_3325 <= 0.0031308000907301903f);
            float _3363 = _3323 * 12.920000076293945f;
            float _3364 = _3324 * 12.920000076293945f;
            float _3365 = _3325 * 12.920000076293945f;
            float _3366 = abs(_3323);
            float _3367 = abs(_3324);
            float _3368 = abs(_3325);
            float _3369 = log2(_3366);
            float _3370 = log2(_3367);
            float _3371 = log2(_3368);
            float _3372 = _3369 * 0.4166666567325592f;
            float _3373 = _3370 * 0.4166666567325592f;
            float _3374 = _3371 * 0.4166666567325592f;
            float _3375 = exp2(_3372);
            float _3376 = exp2(_3373);
            float _3377 = exp2(_3374);
            float _3378 = _3375 * 1.0549999475479126f;
            float _3379 = _3376 * 1.0549999475479126f;
            float _3380 = _3377 * 1.0549999475479126f;
            float _3381 = _3378 + -0.054999999701976776f;
            float _3382 = _3379 + -0.054999999701976776f;
            float _3383 = _3380 + -0.054999999701976776f;
            float _3384 = select(_3360, _3363, _3381);
            float _3385 = select(_3361, _3364, _3382);
            float _3386 = select(_3362, _3365, _3383);
            _3388 = _3384;
            _3389 = _3385;
            _3390 = _3386;
          }
        } else {
          _3388 = _3323;
          _3389 = _3324;
          _3390 = _3325;
        }
        float _3391 = (COM_352[0].InputLutSettings_000) * _3388;
        float _3392 = (COM_352[0].InputLutSettings_000) * _3389;
        float _3393 = (COM_352[0].InputLutSettings_000) * _3390;
        float _3395 = _3391 + (COM_352[0].InputLutSettings_004);
        float _3396 = _3392 + (COM_352[0].InputLutSettings_004);
        float _3397 = _3393 + (COM_352[0].InputLutSettings_004);
        float4 _3399 = t0[0u].SampleLevel(s0, float3(_3395, _3396, _3397), 0.0f);
        bool _3403 = (_3301 == 0);
        if (!_3403) {
          bool _3405 = (_3301 == 1);
          if (!_3405) {
            bool _3407 = (_3301 == 2);
            if (_3407) {
              bool _3409 = (_3399.x > 0.1496579945087433f);
              bool _3410 = (_3399.y > 0.1496579945087433f);
              bool _3411 = (_3399.z > 0.1496579945087433f);
              float _3412 = _3399.x + -0.3855369985103607f;
              float _3413 = _3399.y + -0.3855369985103607f;
              float _3414 = _3399.z + -0.3855369985103607f;
              float _3415 = _3412 * 13.438764572143555f;
              float _3416 = _3413 * 13.438764572143555f;
              float _3417 = _3414 * 13.438764572143555f;
              float _3418 = exp2(_3415);
              float _3419 = exp2(_3416);
              float _3420 = exp2(_3417);
              float _3421 = _3418 + -2.0f;
              float _3422 = _3419 + -2.0f;
              float _3423 = _3420 + -2.0f;
              float _3424 = _3421 * 0.17999999225139618f;
              float _3425 = _3422 * 0.17999999225139618f;
              float _3426 = _3423 * 0.17999999225139618f;
              float _3427 = _3399.x + -0.09280899912118912f;
              float _3428 = _3399.y + -0.09280899912118912f;
              float _3429 = _3399.z + -0.09280899912118912f;
              float _3430 = _3427 * 0.1863010972738266f;
              float _3431 = _3428 * 0.1863010972738266f;
              float _3432 = _3429 * 0.1863010972738266f;
              float _3433 = select(_3409, _3424, _3430);
              float _3434 = select(_3410, _3425, _3431);
              float _3435 = select(_3411, _3426, _3432);
              _3465 = _3433;
              _3466 = _3434;
              _3467 = _3435;
            } else {
              _3465 = _3399.x;
              _3466 = _3399.y;
              _3467 = _3399.z;
            }
          } else {
            bool _3437 = (_3399.x <= 0.040449999272823334f);
            bool _3438 = (_3399.y <= 0.040449999272823334f);
            bool _3439 = (_3399.z <= 0.040449999272823334f);
            float _3440 = _3399.x * 0.07739938050508499f;
            float _3441 = _3399.y * 0.07739938050508499f;
            float _3442 = _3399.z * 0.07739938050508499f;
            float _3443 = _3399.x + 0.054999999701976776f;
            float _3444 = _3399.y + 0.054999999701976776f;
            float _3445 = _3399.z + 0.054999999701976776f;
            float _3446 = _3443 * 0.9478673338890076f;
            float _3447 = _3444 * 0.9478673338890076f;
            float _3448 = _3445 * 0.9478673338890076f;
            float _3449 = abs(_3446);
            float _3450 = abs(_3447);
            float _3451 = abs(_3448);
            float _3452 = log2(_3449);
            float _3453 = log2(_3450);
            float _3454 = log2(_3451);
            float _3455 = _3452 * 2.4000000953674316f;
            float _3456 = _3453 * 2.4000000953674316f;
            float _3457 = _3454 * 2.4000000953674316f;
            float _3458 = exp2(_3455);
            float _3459 = exp2(_3456);
            float _3460 = exp2(_3457);
            float _3461 = select(_3437, _3440, _3458);
            float _3462 = select(_3438, _3441, _3459);
            float _3463 = select(_3439, _3442, _3460);
            _3465 = _3461;
            _3466 = _3462;
            _3467 = _3463;
          }
        } else {
          _3465 = _3399.x;
          _3466 = _3399.y;
          _3467 = _3399.z;
        }
        float _3468 = _3465 / _3322;
        float _3469 = _3466 / _3322;
        float _3470 = _3467 / _3322;
        _3472 = _3468;
        _3473 = _3469;
        _3474 = _3470;
      } else {
        _3472 = _3282;
        _3473 = _3283;
        _3474 = _3284;
      }
      float _3477 = (COM_352[0].InputLutSettings_008) * _3472;
      float _3478 = (COM_352[0].InputLutSettings_008) * _3473;
      float _3479 = (COM_352[0].InputLutSettings_008) * _3474;
      bool _3482 = ((uint)COM_480 > (uint)1);
      if (_3482) {
        bool _3486 = ((COM_352[1].InputLutSettings_000) > 0.0f);
        if (_3486) {
          int _3490 = (COM_352[1].InputLutSettings_012) & 15;
          int _3491 = (uint)((int)(COM_352[1].InputLutSettings_012)) >> 4;
          int _3492 = _3491 & 15;
          bool _3493 = ((uint)_3490 < (uint)2);
          if (_3493) {
            float _3495 = max(_3282, _3283);
            float _3496 = max(_3495, _3284);
            float _3497 = max(_3496, 9.999999974752427e-07f);
            float _3498 = _3497 * 1.9047620296478271f;
            float _3499 = 5.809524059295654f - _3498;
            float _3500 = _3499 * _3497;
            float _3501 = _3500 + -0.42976200580596924f;
            float _3502 = _3501 * 0.25f;
            float _3503 = 1.0f - _3497;
            float _3504 = abs(_3503);
            bool _3505 = (_3504 < 0.5249999761581421f);
            float _3506 = saturate(_3497);
            float _3507 = select(_3505, _3502, _3506);
            float _3508 = _3507 / _3497;
            float _3509 = _3508 * _3282;
            float _3510 = _3508 * _3283;
            float _3511 = _3508 * _3284;
            _3513 = _3508;
            _3514 = _3509;
            _3515 = _3510;
            _3516 = _3511;
          } else {
            _3513 = 1.0f;
            _3514 = _3282;
            _3515 = _3283;
            _3516 = _3284;
          }
          bool _3517 = (_3490 == 0);
          if (!_3517) {
            bool _3519 = (_3490 == 1);
            if (!_3519) {
              bool _3521 = (_3490 == 2);
              if (_3521) {
                bool _3523 = (_3514 > 0.010591000318527222f);
                bool _3524 = (_3515 > 0.010591000318527222f);
                bool _3525 = (_3516 > 0.010591000318527222f);
                float _3526 = _3514 * 5.555555820465088f;
                float _3527 = _3515 * 5.555555820465088f;
                float _3528 = _3516 * 5.555555820465088f;
                float _3529 = _3526 + 0.052271999418735504f;
                float _3530 = _3527 + 0.052271999418735504f;
                float _3531 = _3528 + 0.052271999418735504f;
                float _3532 = log2(_3529);
                float _3533 = log2(_3530);
                float _3534 = log2(_3531);
                float _3535 = _3532 * 0.07441160827875137f;
                float _3536 = _3533 * 0.07441160827875137f;
                float _3537 = _3534 * 0.07441160827875137f;
                float _3538 = _3535 + 0.3855369985103607f;
                float _3539 = _3536 + 0.3855369985103607f;
                float _3540 = _3537 + 0.3855369985103607f;
                float _3541 = _3514 * 5.367654800415039f;
                float _3542 = _3515 * 5.367654800415039f;
                float _3543 = _3516 * 5.367654800415039f;
                float _3544 = _3541 + 0.09280899912118912f;
                float _3545 = _3542 + 0.09280899912118912f;
                float _3546 = _3543 + 0.09280899912118912f;
                float _3547 = select(_3523, _3538, _3544);
                float _3548 = select(_3524, _3539, _3545);
                float _3549 = select(_3525, _3540, _3546);
                _3579 = _3547;
                _3580 = _3548;
                _3581 = _3549;
              } else {
                _3579 = _3514;
                _3580 = _3515;
                _3581 = _3516;
              }
            } else {
              bool _3551 = (_3514 <= 0.0031308000907301903f);
              bool _3552 = (_3515 <= 0.0031308000907301903f);
              bool _3553 = (_3516 <= 0.0031308000907301903f);
              float _3554 = _3514 * 12.920000076293945f;
              float _3555 = _3515 * 12.920000076293945f;
              float _3556 = _3516 * 12.920000076293945f;
              float _3557 = abs(_3514);
              float _3558 = abs(_3515);
              float _3559 = abs(_3516);
              float _3560 = log2(_3557);
              float _3561 = log2(_3558);
              float _3562 = log2(_3559);
              float _3563 = _3560 * 0.4166666567325592f;
              float _3564 = _3561 * 0.4166666567325592f;
              float _3565 = _3562 * 0.4166666567325592f;
              float _3566 = exp2(_3563);
              float _3567 = exp2(_3564);
              float _3568 = exp2(_3565);
              float _3569 = _3566 * 1.0549999475479126f;
              float _3570 = _3567 * 1.0549999475479126f;
              float _3571 = _3568 * 1.0549999475479126f;
              float _3572 = _3569 + -0.054999999701976776f;
              float _3573 = _3570 + -0.054999999701976776f;
              float _3574 = _3571 + -0.054999999701976776f;
              float _3575 = select(_3551, _3554, _3572);
              float _3576 = select(_3552, _3555, _3573);
              float _3577 = select(_3553, _3556, _3574);
              _3579 = _3575;
              _3580 = _3576;
              _3581 = _3577;
            }
          } else {
            _3579 = _3514;
            _3580 = _3515;
            _3581 = _3516;
          }
          float _3582 = (COM_352[1].InputLutSettings_000) * _3579;
          float _3583 = (COM_352[1].InputLutSettings_000) * _3580;
          float _3584 = (COM_352[1].InputLutSettings_000) * _3581;
          float _3586 = _3582 + (COM_352[1].InputLutSettings_004);
          float _3587 = _3583 + (COM_352[1].InputLutSettings_004);
          float _3588 = _3584 + (COM_352[1].InputLutSettings_004);
          float4 _3590 = t0[1u].SampleLevel(s0, float3(_3586, _3587, _3588), 0.0f);
          bool _3594 = (_3492 == 0);
          if (!_3594) {
            bool _3596 = (_3492 == 1);
            if (!_3596) {
              bool _3598 = (_3492 == 2);
              if (_3598) {
                bool _3600 = (_3590.x > 0.1496579945087433f);
                bool _3601 = (_3590.y > 0.1496579945087433f);
                bool _3602 = (_3590.z > 0.1496579945087433f);
                float _3603 = _3590.x + -0.3855369985103607f;
                float _3604 = _3590.y + -0.3855369985103607f;
                float _3605 = _3590.z + -0.3855369985103607f;
                float _3606 = _3603 * 13.438764572143555f;
                float _3607 = _3604 * 13.438764572143555f;
                float _3608 = _3605 * 13.438764572143555f;
                float _3609 = exp2(_3606);
                float _3610 = exp2(_3607);
                float _3611 = exp2(_3608);
                float _3612 = _3609 + -2.0f;
                float _3613 = _3610 + -2.0f;
                float _3614 = _3611 + -2.0f;
                float _3615 = _3612 * 0.17999999225139618f;
                float _3616 = _3613 * 0.17999999225139618f;
                float _3617 = _3614 * 0.17999999225139618f;
                float _3618 = _3590.x + -0.09280899912118912f;
                float _3619 = _3590.y + -0.09280899912118912f;
                float _3620 = _3590.z + -0.09280899912118912f;
                float _3621 = _3618 * 0.1863010972738266f;
                float _3622 = _3619 * 0.1863010972738266f;
                float _3623 = _3620 * 0.1863010972738266f;
                float _3624 = select(_3600, _3615, _3621);
                float _3625 = select(_3601, _3616, _3622);
                float _3626 = select(_3602, _3617, _3623);
                _3656 = _3624;
                _3657 = _3625;
                _3658 = _3626;
              } else {
                _3656 = _3590.x;
                _3657 = _3590.y;
                _3658 = _3590.z;
              }
            } else {
              bool _3628 = (_3590.x <= 0.040449999272823334f);
              bool _3629 = (_3590.y <= 0.040449999272823334f);
              bool _3630 = (_3590.z <= 0.040449999272823334f);
              float _3631 = _3590.x * 0.07739938050508499f;
              float _3632 = _3590.y * 0.07739938050508499f;
              float _3633 = _3590.z * 0.07739938050508499f;
              float _3634 = _3590.x + 0.054999999701976776f;
              float _3635 = _3590.y + 0.054999999701976776f;
              float _3636 = _3590.z + 0.054999999701976776f;
              float _3637 = _3634 * 0.9478673338890076f;
              float _3638 = _3635 * 0.9478673338890076f;
              float _3639 = _3636 * 0.9478673338890076f;
              float _3640 = abs(_3637);
              float _3641 = abs(_3638);
              float _3642 = abs(_3639);
              float _3643 = log2(_3640);
              float _3644 = log2(_3641);
              float _3645 = log2(_3642);
              float _3646 = _3643 * 2.4000000953674316f;
              float _3647 = _3644 * 2.4000000953674316f;
              float _3648 = _3645 * 2.4000000953674316f;
              float _3649 = exp2(_3646);
              float _3650 = exp2(_3647);
              float _3651 = exp2(_3648);
              float _3652 = select(_3628, _3631, _3649);
              float _3653 = select(_3629, _3632, _3650);
              float _3654 = select(_3630, _3633, _3651);
              _3656 = _3652;
              _3657 = _3653;
              _3658 = _3654;
            }
          } else {
            _3656 = _3590.x;
            _3657 = _3590.y;
            _3658 = _3590.z;
          }
          float _3659 = _3656 / _3513;
          float _3660 = _3657 / _3513;
          float _3661 = _3658 / _3513;
          _3663 = _3659;
          _3664 = _3660;
          _3665 = _3661;
        } else {
          _3663 = _3282;
          _3664 = _3283;
          _3665 = _3284;
        }
        float _3668 = (COM_352[1].InputLutSettings_008) * _3663;
        float _3669 = (COM_352[1].InputLutSettings_008) * _3664;
        float _3670 = (COM_352[1].InputLutSettings_008) * _3665;
        float _3671 = _3668 + _3477;
        float _3672 = _3669 + _3478;
        float _3673 = _3670 + _3479;
        _3675 = _3671;
        _3676 = _3672;
        _3677 = _3673;
      } else {
        _3675 = _3477;
        _3676 = _3478;
        _3677 = _3479;
      }
      bool _3680 = ((uint)COM_480 > (uint)2);
      if (_3680) {
        bool _3684 = ((COM_352[2].InputLutSettings_000) > 0.0f);
        if (_3684) {
          int _3688 = (COM_352[2].InputLutSettings_012) & 15;
          int _3689 = (uint)((int)(COM_352[2].InputLutSettings_012)) >> 4;
          int _3690 = _3689 & 15;
          bool _3691 = ((uint)_3688 < (uint)2);
          if (_3691) {
            float _3693 = max(_3282, _3283);
            float _3694 = max(_3693, _3284);
            float _3695 = max(_3694, 9.999999974752427e-07f);
            float _3696 = _3695 * 1.9047620296478271f;
            float _3697 = 5.809524059295654f - _3696;
            float _3698 = _3697 * _3695;
            float _3699 = _3698 + -0.42976200580596924f;
            float _3700 = _3699 * 0.25f;
            float _3701 = 1.0f - _3695;
            float _3702 = abs(_3701);
            bool _3703 = (_3702 < 0.5249999761581421f);
            float _3704 = saturate(_3695);
            float _3705 = select(_3703, _3700, _3704);
            float _3706 = _3705 / _3695;
            float _3707 = _3706 * _3282;
            float _3708 = _3706 * _3283;
            float _3709 = _3706 * _3284;
            _3711 = _3706;
            _3712 = _3707;
            _3713 = _3708;
            _3714 = _3709;
          } else {
            _3711 = 1.0f;
            _3712 = _3282;
            _3713 = _3283;
            _3714 = _3284;
          }
          bool _3715 = (_3688 == 0);
          if (!_3715) {
            bool _3717 = (_3688 == 1);
            if (!_3717) {
              bool _3719 = (_3688 == 2);
              if (_3719) {
                bool _3721 = (_3712 > 0.010591000318527222f);
                bool _3722 = (_3713 > 0.010591000318527222f);
                bool _3723 = (_3714 > 0.010591000318527222f);
                float _3724 = _3712 * 5.555555820465088f;
                float _3725 = _3713 * 5.555555820465088f;
                float _3726 = _3714 * 5.555555820465088f;
                float _3727 = _3724 + 0.052271999418735504f;
                float _3728 = _3725 + 0.052271999418735504f;
                float _3729 = _3726 + 0.052271999418735504f;
                float _3730 = log2(_3727);
                float _3731 = log2(_3728);
                float _3732 = log2(_3729);
                float _3733 = _3730 * 0.07441160827875137f;
                float _3734 = _3731 * 0.07441160827875137f;
                float _3735 = _3732 * 0.07441160827875137f;
                float _3736 = _3733 + 0.3855369985103607f;
                float _3737 = _3734 + 0.3855369985103607f;
                float _3738 = _3735 + 0.3855369985103607f;
                float _3739 = _3712 * 5.367654800415039f;
                float _3740 = _3713 * 5.367654800415039f;
                float _3741 = _3714 * 5.367654800415039f;
                float _3742 = _3739 + 0.09280899912118912f;
                float _3743 = _3740 + 0.09280899912118912f;
                float _3744 = _3741 + 0.09280899912118912f;
                float _3745 = select(_3721, _3736, _3742);
                float _3746 = select(_3722, _3737, _3743);
                float _3747 = select(_3723, _3738, _3744);
                _3777 = _3745;
                _3778 = _3746;
                _3779 = _3747;
              } else {
                _3777 = _3712;
                _3778 = _3713;
                _3779 = _3714;
              }
            } else {
              bool _3749 = (_3712 <= 0.0031308000907301903f);
              bool _3750 = (_3713 <= 0.0031308000907301903f);
              bool _3751 = (_3714 <= 0.0031308000907301903f);
              float _3752 = _3712 * 12.920000076293945f;
              float _3753 = _3713 * 12.920000076293945f;
              float _3754 = _3714 * 12.920000076293945f;
              float _3755 = abs(_3712);
              float _3756 = abs(_3713);
              float _3757 = abs(_3714);
              float _3758 = log2(_3755);
              float _3759 = log2(_3756);
              float _3760 = log2(_3757);
              float _3761 = _3758 * 0.4166666567325592f;
              float _3762 = _3759 * 0.4166666567325592f;
              float _3763 = _3760 * 0.4166666567325592f;
              float _3764 = exp2(_3761);
              float _3765 = exp2(_3762);
              float _3766 = exp2(_3763);
              float _3767 = _3764 * 1.0549999475479126f;
              float _3768 = _3765 * 1.0549999475479126f;
              float _3769 = _3766 * 1.0549999475479126f;
              float _3770 = _3767 + -0.054999999701976776f;
              float _3771 = _3768 + -0.054999999701976776f;
              float _3772 = _3769 + -0.054999999701976776f;
              float _3773 = select(_3749, _3752, _3770);
              float _3774 = select(_3750, _3753, _3771);
              float _3775 = select(_3751, _3754, _3772);
              _3777 = _3773;
              _3778 = _3774;
              _3779 = _3775;
            }
          } else {
            _3777 = _3712;
            _3778 = _3713;
            _3779 = _3714;
          }
          float _3780 = (COM_352[2].InputLutSettings_000) * _3777;
          float _3781 = (COM_352[2].InputLutSettings_000) * _3778;
          float _3782 = (COM_352[2].InputLutSettings_000) * _3779;
          float _3784 = _3780 + (COM_352[2].InputLutSettings_004);
          float _3785 = _3781 + (COM_352[2].InputLutSettings_004);
          float _3786 = _3782 + (COM_352[2].InputLutSettings_004);
          float4 _3788 = t0[2u].SampleLevel(s0, float3(_3784, _3785, _3786), 0.0f);
          bool _3792 = (_3690 == 0);
          if (!_3792) {
            bool _3794 = (_3690 == 1);
            if (!_3794) {
              bool _3796 = (_3690 == 2);
              if (_3796) {
                bool _3798 = (_3788.x > 0.1496579945087433f);
                bool _3799 = (_3788.y > 0.1496579945087433f);
                bool _3800 = (_3788.z > 0.1496579945087433f);
                float _3801 = _3788.x + -0.3855369985103607f;
                float _3802 = _3788.y + -0.3855369985103607f;
                float _3803 = _3788.z + -0.3855369985103607f;
                float _3804 = _3801 * 13.438764572143555f;
                float _3805 = _3802 * 13.438764572143555f;
                float _3806 = _3803 * 13.438764572143555f;
                float _3807 = exp2(_3804);
                float _3808 = exp2(_3805);
                float _3809 = exp2(_3806);
                float _3810 = _3807 + -2.0f;
                float _3811 = _3808 + -2.0f;
                float _3812 = _3809 + -2.0f;
                float _3813 = _3810 * 0.17999999225139618f;
                float _3814 = _3811 * 0.17999999225139618f;
                float _3815 = _3812 * 0.17999999225139618f;
                float _3816 = _3788.x + -0.09280899912118912f;
                float _3817 = _3788.y + -0.09280899912118912f;
                float _3818 = _3788.z + -0.09280899912118912f;
                float _3819 = _3816 * 0.1863010972738266f;
                float _3820 = _3817 * 0.1863010972738266f;
                float _3821 = _3818 * 0.1863010972738266f;
                float _3822 = select(_3798, _3813, _3819);
                float _3823 = select(_3799, _3814, _3820);
                float _3824 = select(_3800, _3815, _3821);
                _3854 = _3822;
                _3855 = _3823;
                _3856 = _3824;
              } else {
                _3854 = _3788.x;
                _3855 = _3788.y;
                _3856 = _3788.z;
              }
            } else {
              bool _3826 = (_3788.x <= 0.040449999272823334f);
              bool _3827 = (_3788.y <= 0.040449999272823334f);
              bool _3828 = (_3788.z <= 0.040449999272823334f);
              float _3829 = _3788.x * 0.07739938050508499f;
              float _3830 = _3788.y * 0.07739938050508499f;
              float _3831 = _3788.z * 0.07739938050508499f;
              float _3832 = _3788.x + 0.054999999701976776f;
              float _3833 = _3788.y + 0.054999999701976776f;
              float _3834 = _3788.z + 0.054999999701976776f;
              float _3835 = _3832 * 0.9478673338890076f;
              float _3836 = _3833 * 0.9478673338890076f;
              float _3837 = _3834 * 0.9478673338890076f;
              float _3838 = abs(_3835);
              float _3839 = abs(_3836);
              float _3840 = abs(_3837);
              float _3841 = log2(_3838);
              float _3842 = log2(_3839);
              float _3843 = log2(_3840);
              float _3844 = _3841 * 2.4000000953674316f;
              float _3845 = _3842 * 2.4000000953674316f;
              float _3846 = _3843 * 2.4000000953674316f;
              float _3847 = exp2(_3844);
              float _3848 = exp2(_3845);
              float _3849 = exp2(_3846);
              float _3850 = select(_3826, _3829, _3847);
              float _3851 = select(_3827, _3830, _3848);
              float _3852 = select(_3828, _3831, _3849);
              _3854 = _3850;
              _3855 = _3851;
              _3856 = _3852;
            }
          } else {
            _3854 = _3788.x;
            _3855 = _3788.y;
            _3856 = _3788.z;
          }
          float _3857 = _3854 / _3711;
          float _3858 = _3855 / _3711;
          float _3859 = _3856 / _3711;
          _3861 = _3857;
          _3862 = _3858;
          _3863 = _3859;
        } else {
          _3861 = _3282;
          _3862 = _3283;
          _3863 = _3284;
        }
        float _3866 = (COM_352[2].InputLutSettings_008) * _3861;
        float _3867 = (COM_352[2].InputLutSettings_008) * _3862;
        float _3868 = (COM_352[2].InputLutSettings_008) * _3863;
        float _3869 = _3866 + _3675;
        float _3870 = _3867 + _3676;
        float _3871 = _3868 + _3677;
        _3873 = _3869;
        _3874 = _3870;
        _3875 = _3871;
      } else {
        _3873 = _3675;
        _3874 = _3676;
        _3875 = _3677;
      }
      bool _3878 = ((uint)COM_480 > (uint)3);
      if (_3878) {
        bool _3882 = ((COM_352[3].InputLutSettings_000) > 0.0f);
        if (_3882) {
          int _3886 = (COM_352[3].InputLutSettings_012) & 15;
          int _3887 = (uint)((int)(COM_352[3].InputLutSettings_012)) >> 4;
          int _3888 = _3887 & 15;
          bool _3889 = ((uint)_3886 < (uint)2);
          if (_3889) {
            float _3891 = max(_3282, _3283);
            float _3892 = max(_3891, _3284);
            float _3893 = max(_3892, 9.999999974752427e-07f);
            float _3894 = _3893 * 1.9047620296478271f;
            float _3895 = 5.809524059295654f - _3894;
            float _3896 = _3895 * _3893;
            float _3897 = _3896 + -0.42976200580596924f;
            float _3898 = _3897 * 0.25f;
            float _3899 = 1.0f - _3893;
            float _3900 = abs(_3899);
            bool _3901 = (_3900 < 0.5249999761581421f);
            float _3902 = saturate(_3893);
            float _3903 = select(_3901, _3898, _3902);
            float _3904 = _3903 / _3893;
            float _3905 = _3904 * _3282;
            float _3906 = _3904 * _3283;
            float _3907 = _3904 * _3284;
            _3909 = _3904;
            _3910 = _3905;
            _3911 = _3906;
            _3912 = _3907;
          } else {
            _3909 = 1.0f;
            _3910 = _3282;
            _3911 = _3283;
            _3912 = _3284;
          }
          bool _3913 = (_3886 == 0);
          if (!_3913) {
            bool _3915 = (_3886 == 1);
            if (!_3915) {
              bool _3917 = (_3886 == 2);
              if (_3917) {
                bool _3919 = (_3910 > 0.010591000318527222f);
                bool _3920 = (_3911 > 0.010591000318527222f);
                bool _3921 = (_3912 > 0.010591000318527222f);
                float _3922 = _3910 * 5.555555820465088f;
                float _3923 = _3911 * 5.555555820465088f;
                float _3924 = _3912 * 5.555555820465088f;
                float _3925 = _3922 + 0.052271999418735504f;
                float _3926 = _3923 + 0.052271999418735504f;
                float _3927 = _3924 + 0.052271999418735504f;
                float _3928 = log2(_3925);
                float _3929 = log2(_3926);
                float _3930 = log2(_3927);
                float _3931 = _3928 * 0.07441160827875137f;
                float _3932 = _3929 * 0.07441160827875137f;
                float _3933 = _3930 * 0.07441160827875137f;
                float _3934 = _3931 + 0.3855369985103607f;
                float _3935 = _3932 + 0.3855369985103607f;
                float _3936 = _3933 + 0.3855369985103607f;
                float _3937 = _3910 * 5.367654800415039f;
                float _3938 = _3911 * 5.367654800415039f;
                float _3939 = _3912 * 5.367654800415039f;
                float _3940 = _3937 + 0.09280899912118912f;
                float _3941 = _3938 + 0.09280899912118912f;
                float _3942 = _3939 + 0.09280899912118912f;
                float _3943 = select(_3919, _3934, _3940);
                float _3944 = select(_3920, _3935, _3941);
                float _3945 = select(_3921, _3936, _3942);
                _3975 = _3943;
                _3976 = _3944;
                _3977 = _3945;
              } else {
                _3975 = _3910;
                _3976 = _3911;
                _3977 = _3912;
              }
            } else {
              bool _3947 = (_3910 <= 0.0031308000907301903f);
              bool _3948 = (_3911 <= 0.0031308000907301903f);
              bool _3949 = (_3912 <= 0.0031308000907301903f);
              float _3950 = _3910 * 12.920000076293945f;
              float _3951 = _3911 * 12.920000076293945f;
              float _3952 = _3912 * 12.920000076293945f;
              float _3953 = abs(_3910);
              float _3954 = abs(_3911);
              float _3955 = abs(_3912);
              float _3956 = log2(_3953);
              float _3957 = log2(_3954);
              float _3958 = log2(_3955);
              float _3959 = _3956 * 0.4166666567325592f;
              float _3960 = _3957 * 0.4166666567325592f;
              float _3961 = _3958 * 0.4166666567325592f;
              float _3962 = exp2(_3959);
              float _3963 = exp2(_3960);
              float _3964 = exp2(_3961);
              float _3965 = _3962 * 1.0549999475479126f;
              float _3966 = _3963 * 1.0549999475479126f;
              float _3967 = _3964 * 1.0549999475479126f;
              float _3968 = _3965 + -0.054999999701976776f;
              float _3969 = _3966 + -0.054999999701976776f;
              float _3970 = _3967 + -0.054999999701976776f;
              float _3971 = select(_3947, _3950, _3968);
              float _3972 = select(_3948, _3951, _3969);
              float _3973 = select(_3949, _3952, _3970);
              _3975 = _3971;
              _3976 = _3972;
              _3977 = _3973;
            }
          } else {
            _3975 = _3910;
            _3976 = _3911;
            _3977 = _3912;
          }
          float _3978 = (COM_352[3].InputLutSettings_000) * _3975;
          float _3979 = (COM_352[3].InputLutSettings_000) * _3976;
          float _3980 = (COM_352[3].InputLutSettings_000) * _3977;
          float _3982 = _3978 + (COM_352[3].InputLutSettings_004);
          float _3983 = _3979 + (COM_352[3].InputLutSettings_004);
          float _3984 = _3980 + (COM_352[3].InputLutSettings_004);
          float4 _3986 = t0[3u].SampleLevel(s0, float3(_3982, _3983, _3984), 0.0f);
          bool _3990 = (_3888 == 0);
          if (!_3990) {
            bool _3992 = (_3888 == 1);
            if (!_3992) {
              bool _3994 = (_3888 == 2);
              if (_3994) {
                bool _3996 = (_3986.x > 0.1496579945087433f);
                bool _3997 = (_3986.y > 0.1496579945087433f);
                bool _3998 = (_3986.z > 0.1496579945087433f);
                float _3999 = _3986.x + -0.3855369985103607f;
                float _4000 = _3986.y + -0.3855369985103607f;
                float _4001 = _3986.z + -0.3855369985103607f;
                float _4002 = _3999 * 13.438764572143555f;
                float _4003 = _4000 * 13.438764572143555f;
                float _4004 = _4001 * 13.438764572143555f;
                float _4005 = exp2(_4002);
                float _4006 = exp2(_4003);
                float _4007 = exp2(_4004);
                float _4008 = _4005 + -2.0f;
                float _4009 = _4006 + -2.0f;
                float _4010 = _4007 + -2.0f;
                float _4011 = _4008 * 0.17999999225139618f;
                float _4012 = _4009 * 0.17999999225139618f;
                float _4013 = _4010 * 0.17999999225139618f;
                float _4014 = _3986.x + -0.09280899912118912f;
                float _4015 = _3986.y + -0.09280899912118912f;
                float _4016 = _3986.z + -0.09280899912118912f;
                float _4017 = _4014 * 0.1863010972738266f;
                float _4018 = _4015 * 0.1863010972738266f;
                float _4019 = _4016 * 0.1863010972738266f;
                float _4020 = select(_3996, _4011, _4017);
                float _4021 = select(_3997, _4012, _4018);
                float _4022 = select(_3998, _4013, _4019);
                _4052 = _4020;
                _4053 = _4021;
                _4054 = _4022;
              } else {
                _4052 = _3986.x;
                _4053 = _3986.y;
                _4054 = _3986.z;
              }
            } else {
              bool _4024 = (_3986.x <= 0.040449999272823334f);
              bool _4025 = (_3986.y <= 0.040449999272823334f);
              bool _4026 = (_3986.z <= 0.040449999272823334f);
              float _4027 = _3986.x * 0.07739938050508499f;
              float _4028 = _3986.y * 0.07739938050508499f;
              float _4029 = _3986.z * 0.07739938050508499f;
              float _4030 = _3986.x + 0.054999999701976776f;
              float _4031 = _3986.y + 0.054999999701976776f;
              float _4032 = _3986.z + 0.054999999701976776f;
              float _4033 = _4030 * 0.9478673338890076f;
              float _4034 = _4031 * 0.9478673338890076f;
              float _4035 = _4032 * 0.9478673338890076f;
              float _4036 = abs(_4033);
              float _4037 = abs(_4034);
              float _4038 = abs(_4035);
              float _4039 = log2(_4036);
              float _4040 = log2(_4037);
              float _4041 = log2(_4038);
              float _4042 = _4039 * 2.4000000953674316f;
              float _4043 = _4040 * 2.4000000953674316f;
              float _4044 = _4041 * 2.4000000953674316f;
              float _4045 = exp2(_4042);
              float _4046 = exp2(_4043);
              float _4047 = exp2(_4044);
              float _4048 = select(_4024, _4027, _4045);
              float _4049 = select(_4025, _4028, _4046);
              float _4050 = select(_4026, _4029, _4047);
              _4052 = _4048;
              _4053 = _4049;
              _4054 = _4050;
            }
          } else {
            _4052 = _3986.x;
            _4053 = _3986.y;
            _4054 = _3986.z;
          }
          float _4055 = _4052 / _3909;
          float _4056 = _4053 / _3909;
          float _4057 = _4054 / _3909;
          _4059 = _4055;
          _4060 = _4056;
          _4061 = _4057;
        } else {
          _4059 = _3282;
          _4060 = _3283;
          _4061 = _3284;
        }
        float _4064 = (COM_352[3].InputLutSettings_008) * _4059;
        float _4065 = (COM_352[3].InputLutSettings_008) * _4060;
        float _4066 = (COM_352[3].InputLutSettings_008) * _4061;
        float _4067 = _4064 + _3873;
        float _4068 = _4065 + _3874;
        float _4069 = _4066 + _3875;
        _4071 = _4067;
        _4072 = _4068;
        _4073 = _4069;
      } else {
        _4071 = _3873;
        _4072 = _3874;
        _4073 = _3875;
      }
      bool _4076 = ((uint)COM_480 > (uint)4);
      if (_4076) {
        bool _4080 = ((COM_352[4].InputLutSettings_000) > 0.0f);
        if (_4080) {
          int _4084 = (COM_352[4].InputLutSettings_012) & 15;
          int _4085 = (uint)((int)(COM_352[4].InputLutSettings_012)) >> 4;
          int _4086 = _4085 & 15;
          bool _4087 = ((uint)_4084 < (uint)2);
          if (_4087) {
            float _4089 = max(_3282, _3283);
            float _4090 = max(_4089, _3284);
            float _4091 = max(_4090, 9.999999974752427e-07f);
            float _4092 = _4091 * 1.9047620296478271f;
            float _4093 = 5.809524059295654f - _4092;
            float _4094 = _4093 * _4091;
            float _4095 = _4094 + -0.42976200580596924f;
            float _4096 = _4095 * 0.25f;
            float _4097 = 1.0f - _4091;
            float _4098 = abs(_4097);
            bool _4099 = (_4098 < 0.5249999761581421f);
            float _4100 = saturate(_4091);
            float _4101 = select(_4099, _4096, _4100);
            float _4102 = _4101 / _4091;
            float _4103 = _4102 * _3282;
            float _4104 = _4102 * _3283;
            float _4105 = _4102 * _3284;
            _4107 = _4102;
            _4108 = _4103;
            _4109 = _4104;
            _4110 = _4105;
          } else {
            _4107 = 1.0f;
            _4108 = _3282;
            _4109 = _3283;
            _4110 = _3284;
          }
          bool _4111 = (_4084 == 0);
          if (!_4111) {
            bool _4113 = (_4084 == 1);
            if (!_4113) {
              bool _4115 = (_4084 == 2);
              if (_4115) {
                bool _4117 = (_4108 > 0.010591000318527222f);
                bool _4118 = (_4109 > 0.010591000318527222f);
                bool _4119 = (_4110 > 0.010591000318527222f);
                float _4120 = _4108 * 5.555555820465088f;
                float _4121 = _4109 * 5.555555820465088f;
                float _4122 = _4110 * 5.555555820465088f;
                float _4123 = _4120 + 0.052271999418735504f;
                float _4124 = _4121 + 0.052271999418735504f;
                float _4125 = _4122 + 0.052271999418735504f;
                float _4126 = log2(_4123);
                float _4127 = log2(_4124);
                float _4128 = log2(_4125);
                float _4129 = _4126 * 0.07441160827875137f;
                float _4130 = _4127 * 0.07441160827875137f;
                float _4131 = _4128 * 0.07441160827875137f;
                float _4132 = _4129 + 0.3855369985103607f;
                float _4133 = _4130 + 0.3855369985103607f;
                float _4134 = _4131 + 0.3855369985103607f;
                float _4135 = _4108 * 5.367654800415039f;
                float _4136 = _4109 * 5.367654800415039f;
                float _4137 = _4110 * 5.367654800415039f;
                float _4138 = _4135 + 0.09280899912118912f;
                float _4139 = _4136 + 0.09280899912118912f;
                float _4140 = _4137 + 0.09280899912118912f;
                float _4141 = select(_4117, _4132, _4138);
                float _4142 = select(_4118, _4133, _4139);
                float _4143 = select(_4119, _4134, _4140);
                _4173 = _4141;
                _4174 = _4142;
                _4175 = _4143;
              } else {
                _4173 = _4108;
                _4174 = _4109;
                _4175 = _4110;
              }
            } else {
              bool _4145 = (_4108 <= 0.0031308000907301903f);
              bool _4146 = (_4109 <= 0.0031308000907301903f);
              bool _4147 = (_4110 <= 0.0031308000907301903f);
              float _4148 = _4108 * 12.920000076293945f;
              float _4149 = _4109 * 12.920000076293945f;
              float _4150 = _4110 * 12.920000076293945f;
              float _4151 = abs(_4108);
              float _4152 = abs(_4109);
              float _4153 = abs(_4110);
              float _4154 = log2(_4151);
              float _4155 = log2(_4152);
              float _4156 = log2(_4153);
              float _4157 = _4154 * 0.4166666567325592f;
              float _4158 = _4155 * 0.4166666567325592f;
              float _4159 = _4156 * 0.4166666567325592f;
              float _4160 = exp2(_4157);
              float _4161 = exp2(_4158);
              float _4162 = exp2(_4159);
              float _4163 = _4160 * 1.0549999475479126f;
              float _4164 = _4161 * 1.0549999475479126f;
              float _4165 = _4162 * 1.0549999475479126f;
              float _4166 = _4163 + -0.054999999701976776f;
              float _4167 = _4164 + -0.054999999701976776f;
              float _4168 = _4165 + -0.054999999701976776f;
              float _4169 = select(_4145, _4148, _4166);
              float _4170 = select(_4146, _4149, _4167);
              float _4171 = select(_4147, _4150, _4168);
              _4173 = _4169;
              _4174 = _4170;
              _4175 = _4171;
            }
          } else {
            _4173 = _4108;
            _4174 = _4109;
            _4175 = _4110;
          }
          float _4176 = (COM_352[4].InputLutSettings_000) * _4173;
          float _4177 = (COM_352[4].InputLutSettings_000) * _4174;
          float _4178 = (COM_352[4].InputLutSettings_000) * _4175;
          float _4180 = _4176 + (COM_352[4].InputLutSettings_004);
          float _4181 = _4177 + (COM_352[4].InputLutSettings_004);
          float _4182 = _4178 + (COM_352[4].InputLutSettings_004);
          float4 _4184 = t0[4u].SampleLevel(s0, float3(_4180, _4181, _4182), 0.0f);
          bool _4188 = (_4086 == 0);
          if (!_4188) {
            bool _4190 = (_4086 == 1);
            if (!_4190) {
              bool _4192 = (_4086 == 2);
              if (_4192) {
                bool _4194 = (_4184.x > 0.1496579945087433f);
                bool _4195 = (_4184.y > 0.1496579945087433f);
                bool _4196 = (_4184.z > 0.1496579945087433f);
                float _4197 = _4184.x + -0.3855369985103607f;
                float _4198 = _4184.y + -0.3855369985103607f;
                float _4199 = _4184.z + -0.3855369985103607f;
                float _4200 = _4197 * 13.438764572143555f;
                float _4201 = _4198 * 13.438764572143555f;
                float _4202 = _4199 * 13.438764572143555f;
                float _4203 = exp2(_4200);
                float _4204 = exp2(_4201);
                float _4205 = exp2(_4202);
                float _4206 = _4203 + -2.0f;
                float _4207 = _4204 + -2.0f;
                float _4208 = _4205 + -2.0f;
                float _4209 = _4206 * 0.17999999225139618f;
                float _4210 = _4207 * 0.17999999225139618f;
                float _4211 = _4208 * 0.17999999225139618f;
                float _4212 = _4184.x + -0.09280899912118912f;
                float _4213 = _4184.y + -0.09280899912118912f;
                float _4214 = _4184.z + -0.09280899912118912f;
                float _4215 = _4212 * 0.1863010972738266f;
                float _4216 = _4213 * 0.1863010972738266f;
                float _4217 = _4214 * 0.1863010972738266f;
                float _4218 = select(_4194, _4209, _4215);
                float _4219 = select(_4195, _4210, _4216);
                float _4220 = select(_4196, _4211, _4217);
                _4250 = _4218;
                _4251 = _4219;
                _4252 = _4220;
              } else {
                _4250 = _4184.x;
                _4251 = _4184.y;
                _4252 = _4184.z;
              }
            } else {
              bool _4222 = (_4184.x <= 0.040449999272823334f);
              bool _4223 = (_4184.y <= 0.040449999272823334f);
              bool _4224 = (_4184.z <= 0.040449999272823334f);
              float _4225 = _4184.x * 0.07739938050508499f;
              float _4226 = _4184.y * 0.07739938050508499f;
              float _4227 = _4184.z * 0.07739938050508499f;
              float _4228 = _4184.x + 0.054999999701976776f;
              float _4229 = _4184.y + 0.054999999701976776f;
              float _4230 = _4184.z + 0.054999999701976776f;
              float _4231 = _4228 * 0.9478673338890076f;
              float _4232 = _4229 * 0.9478673338890076f;
              float _4233 = _4230 * 0.9478673338890076f;
              float _4234 = abs(_4231);
              float _4235 = abs(_4232);
              float _4236 = abs(_4233);
              float _4237 = log2(_4234);
              float _4238 = log2(_4235);
              float _4239 = log2(_4236);
              float _4240 = _4237 * 2.4000000953674316f;
              float _4241 = _4238 * 2.4000000953674316f;
              float _4242 = _4239 * 2.4000000953674316f;
              float _4243 = exp2(_4240);
              float _4244 = exp2(_4241);
              float _4245 = exp2(_4242);
              float _4246 = select(_4222, _4225, _4243);
              float _4247 = select(_4223, _4226, _4244);
              float _4248 = select(_4224, _4227, _4245);
              _4250 = _4246;
              _4251 = _4247;
              _4252 = _4248;
            }
          } else {
            _4250 = _4184.x;
            _4251 = _4184.y;
            _4252 = _4184.z;
          }
          float _4253 = _4250 / _4107;
          float _4254 = _4251 / _4107;
          float _4255 = _4252 / _4107;
          _4257 = _4253;
          _4258 = _4254;
          _4259 = _4255;
        } else {
          _4257 = _3282;
          _4258 = _3283;
          _4259 = _3284;
        }
        float _4262 = (COM_352[4].InputLutSettings_008) * _4257;
        float _4263 = (COM_352[4].InputLutSettings_008) * _4258;
        float _4264 = (COM_352[4].InputLutSettings_008) * _4259;
        float _4265 = _4262 + _4071;
        float _4266 = _4263 + _4072;
        float _4267 = _4264 + _4073;
        _4269 = _4265;
        _4270 = _4266;
        _4271 = _4267;
      } else {
        _4269 = _4071;
        _4270 = _4072;
        _4271 = _4073;
      }
      bool _4274 = ((uint)COM_480 > (uint)5);
      if (_4274) {
        bool _4278 = ((COM_352[5].InputLutSettings_000) > 0.0f);
        if (_4278) {
          int _4282 = (COM_352[5].InputLutSettings_012) & 15;
          int _4283 = (uint)((int)(COM_352[5].InputLutSettings_012)) >> 4;
          int _4284 = _4283 & 15;
          bool _4285 = ((uint)_4282 < (uint)2);
          if (_4285) {
            float _4287 = max(_3282, _3283);
            float _4288 = max(_4287, _3284);
            float _4289 = max(_4288, 9.999999974752427e-07f);
            float _4290 = _4289 * 1.9047620296478271f;
            float _4291 = 5.809524059295654f - _4290;
            float _4292 = _4291 * _4289;
            float _4293 = _4292 + -0.42976200580596924f;
            float _4294 = _4293 * 0.25f;
            float _4295 = 1.0f - _4289;
            float _4296 = abs(_4295);
            bool _4297 = (_4296 < 0.5249999761581421f);
            float _4298 = saturate(_4289);
            float _4299 = select(_4297, _4294, _4298);
            float _4300 = _4299 / _4289;
            float _4301 = _4300 * _3282;
            float _4302 = _4300 * _3283;
            float _4303 = _4300 * _3284;
            _4305 = _4300;
            _4306 = _4301;
            _4307 = _4302;
            _4308 = _4303;
          } else {
            _4305 = 1.0f;
            _4306 = _3282;
            _4307 = _3283;
            _4308 = _3284;
          }
          bool _4309 = (_4282 == 0);
          if (!_4309) {
            bool _4311 = (_4282 == 1);
            if (!_4311) {
              bool _4313 = (_4282 == 2);
              if (_4313) {
                bool _4315 = (_4306 > 0.010591000318527222f);
                bool _4316 = (_4307 > 0.010591000318527222f);
                bool _4317 = (_4308 > 0.010591000318527222f);
                float _4318 = _4306 * 5.555555820465088f;
                float _4319 = _4307 * 5.555555820465088f;
                float _4320 = _4308 * 5.555555820465088f;
                float _4321 = _4318 + 0.052271999418735504f;
                float _4322 = _4319 + 0.052271999418735504f;
                float _4323 = _4320 + 0.052271999418735504f;
                float _4324 = log2(_4321);
                float _4325 = log2(_4322);
                float _4326 = log2(_4323);
                float _4327 = _4324 * 0.07441160827875137f;
                float _4328 = _4325 * 0.07441160827875137f;
                float _4329 = _4326 * 0.07441160827875137f;
                float _4330 = _4327 + 0.3855369985103607f;
                float _4331 = _4328 + 0.3855369985103607f;
                float _4332 = _4329 + 0.3855369985103607f;
                float _4333 = _4306 * 5.367654800415039f;
                float _4334 = _4307 * 5.367654800415039f;
                float _4335 = _4308 * 5.367654800415039f;
                float _4336 = _4333 + 0.09280899912118912f;
                float _4337 = _4334 + 0.09280899912118912f;
                float _4338 = _4335 + 0.09280899912118912f;
                float _4339 = select(_4315, _4330, _4336);
                float _4340 = select(_4316, _4331, _4337);
                float _4341 = select(_4317, _4332, _4338);
                _4371 = _4339;
                _4372 = _4340;
                _4373 = _4341;
              } else {
                _4371 = _4306;
                _4372 = _4307;
                _4373 = _4308;
              }
            } else {
              bool _4343 = (_4306 <= 0.0031308000907301903f);
              bool _4344 = (_4307 <= 0.0031308000907301903f);
              bool _4345 = (_4308 <= 0.0031308000907301903f);
              float _4346 = _4306 * 12.920000076293945f;
              float _4347 = _4307 * 12.920000076293945f;
              float _4348 = _4308 * 12.920000076293945f;
              float _4349 = abs(_4306);
              float _4350 = abs(_4307);
              float _4351 = abs(_4308);
              float _4352 = log2(_4349);
              float _4353 = log2(_4350);
              float _4354 = log2(_4351);
              float _4355 = _4352 * 0.4166666567325592f;
              float _4356 = _4353 * 0.4166666567325592f;
              float _4357 = _4354 * 0.4166666567325592f;
              float _4358 = exp2(_4355);
              float _4359 = exp2(_4356);
              float _4360 = exp2(_4357);
              float _4361 = _4358 * 1.0549999475479126f;
              float _4362 = _4359 * 1.0549999475479126f;
              float _4363 = _4360 * 1.0549999475479126f;
              float _4364 = _4361 + -0.054999999701976776f;
              float _4365 = _4362 + -0.054999999701976776f;
              float _4366 = _4363 + -0.054999999701976776f;
              float _4367 = select(_4343, _4346, _4364);
              float _4368 = select(_4344, _4347, _4365);
              float _4369 = select(_4345, _4348, _4366);
              _4371 = _4367;
              _4372 = _4368;
              _4373 = _4369;
            }
          } else {
            _4371 = _4306;
            _4372 = _4307;
            _4373 = _4308;
          }
          float _4374 = (COM_352[5].InputLutSettings_000) * _4371;
          float _4375 = (COM_352[5].InputLutSettings_000) * _4372;
          float _4376 = (COM_352[5].InputLutSettings_000) * _4373;
          float _4378 = _4374 + (COM_352[5].InputLutSettings_004);
          float _4379 = _4375 + (COM_352[5].InputLutSettings_004);
          float _4380 = _4376 + (COM_352[5].InputLutSettings_004);
          float4 _4382 = t0[5u].SampleLevel(s0, float3(_4378, _4379, _4380), 0.0f);
          bool _4386 = (_4284 == 0);
          if (!_4386) {
            bool _4388 = (_4284 == 1);
            if (!_4388) {
              bool _4390 = (_4284 == 2);
              if (_4390) {
                bool _4392 = (_4382.x > 0.1496579945087433f);
                bool _4393 = (_4382.y > 0.1496579945087433f);
                bool _4394 = (_4382.z > 0.1496579945087433f);
                float _4395 = _4382.x + -0.3855369985103607f;
                float _4396 = _4382.y + -0.3855369985103607f;
                float _4397 = _4382.z + -0.3855369985103607f;
                float _4398 = _4395 * 13.438764572143555f;
                float _4399 = _4396 * 13.438764572143555f;
                float _4400 = _4397 * 13.438764572143555f;
                float _4401 = exp2(_4398);
                float _4402 = exp2(_4399);
                float _4403 = exp2(_4400);
                float _4404 = _4401 + -2.0f;
                float _4405 = _4402 + -2.0f;
                float _4406 = _4403 + -2.0f;
                float _4407 = _4404 * 0.17999999225139618f;
                float _4408 = _4405 * 0.17999999225139618f;
                float _4409 = _4406 * 0.17999999225139618f;
                float _4410 = _4382.x + -0.09280899912118912f;
                float _4411 = _4382.y + -0.09280899912118912f;
                float _4412 = _4382.z + -0.09280899912118912f;
                float _4413 = _4410 * 0.1863010972738266f;
                float _4414 = _4411 * 0.1863010972738266f;
                float _4415 = _4412 * 0.1863010972738266f;
                float _4416 = select(_4392, _4407, _4413);
                float _4417 = select(_4393, _4408, _4414);
                float _4418 = select(_4394, _4409, _4415);
                _4448 = _4416;
                _4449 = _4417;
                _4450 = _4418;
              } else {
                _4448 = _4382.x;
                _4449 = _4382.y;
                _4450 = _4382.z;
              }
            } else {
              bool _4420 = (_4382.x <= 0.040449999272823334f);
              bool _4421 = (_4382.y <= 0.040449999272823334f);
              bool _4422 = (_4382.z <= 0.040449999272823334f);
              float _4423 = _4382.x * 0.07739938050508499f;
              float _4424 = _4382.y * 0.07739938050508499f;
              float _4425 = _4382.z * 0.07739938050508499f;
              float _4426 = _4382.x + 0.054999999701976776f;
              float _4427 = _4382.y + 0.054999999701976776f;
              float _4428 = _4382.z + 0.054999999701976776f;
              float _4429 = _4426 * 0.9478673338890076f;
              float _4430 = _4427 * 0.9478673338890076f;
              float _4431 = _4428 * 0.9478673338890076f;
              float _4432 = abs(_4429);
              float _4433 = abs(_4430);
              float _4434 = abs(_4431);
              float _4435 = log2(_4432);
              float _4436 = log2(_4433);
              float _4437 = log2(_4434);
              float _4438 = _4435 * 2.4000000953674316f;
              float _4439 = _4436 * 2.4000000953674316f;
              float _4440 = _4437 * 2.4000000953674316f;
              float _4441 = exp2(_4438);
              float _4442 = exp2(_4439);
              float _4443 = exp2(_4440);
              float _4444 = select(_4420, _4423, _4441);
              float _4445 = select(_4421, _4424, _4442);
              float _4446 = select(_4422, _4425, _4443);
              _4448 = _4444;
              _4449 = _4445;
              _4450 = _4446;
            }
          } else {
            _4448 = _4382.x;
            _4449 = _4382.y;
            _4450 = _4382.z;
          }
          float _4451 = _4448 / _4305;
          float _4452 = _4449 / _4305;
          float _4453 = _4450 / _4305;
          _4455 = _4451;
          _4456 = _4452;
          _4457 = _4453;
        } else {
          _4455 = _3282;
          _4456 = _3283;
          _4457 = _3284;
        }
        float _4460 = (COM_352[5].InputLutSettings_008) * _4455;
        float _4461 = (COM_352[5].InputLutSettings_008) * _4456;
        float _4462 = (COM_352[5].InputLutSettings_008) * _4457;
        float _4463 = _4460 + _4269;
        float _4464 = _4461 + _4270;
        float _4465 = _4462 + _4271;
        _4467 = _4463;
        _4468 = _4464;
        _4469 = _4465;
      } else {
        _4467 = _4269;
        _4468 = _4270;
        _4469 = _4271;
      }
      bool _4472 = ((uint)COM_480 > (uint)6);
      if (_4472) {
        bool _4476 = ((COM_352[6].InputLutSettings_000) > 0.0f);
        if (_4476) {
          int _4480 = (COM_352[6].InputLutSettings_012) & 15;
          int _4481 = (uint)((int)(COM_352[6].InputLutSettings_012)) >> 4;
          int _4482 = _4481 & 15;
          bool _4483 = ((uint)_4480 < (uint)2);
          if (_4483) {
            float _4485 = max(_3282, _3283);
            float _4486 = max(_4485, _3284);
            float _4487 = max(_4486, 9.999999974752427e-07f);
            float _4488 = _4487 * 1.9047620296478271f;
            float _4489 = 5.809524059295654f - _4488;
            float _4490 = _4489 * _4487;
            float _4491 = _4490 + -0.42976200580596924f;
            float _4492 = _4491 * 0.25f;
            float _4493 = 1.0f - _4487;
            float _4494 = abs(_4493);
            bool _4495 = (_4494 < 0.5249999761581421f);
            float _4496 = saturate(_4487);
            float _4497 = select(_4495, _4492, _4496);
            float _4498 = _4497 / _4487;
            float _4499 = _4498 * _3282;
            float _4500 = _4498 * _3283;
            float _4501 = _4498 * _3284;
            _4503 = _4498;
            _4504 = _4499;
            _4505 = _4500;
            _4506 = _4501;
          } else {
            _4503 = 1.0f;
            _4504 = _3282;
            _4505 = _3283;
            _4506 = _3284;
          }
          bool _4507 = (_4480 == 0);
          if (!_4507) {
            bool _4509 = (_4480 == 1);
            if (!_4509) {
              bool _4511 = (_4480 == 2);
              if (_4511) {
                bool _4513 = (_4504 > 0.010591000318527222f);
                bool _4514 = (_4505 > 0.010591000318527222f);
                bool _4515 = (_4506 > 0.010591000318527222f);
                float _4516 = _4504 * 5.555555820465088f;
                float _4517 = _4505 * 5.555555820465088f;
                float _4518 = _4506 * 5.555555820465088f;
                float _4519 = _4516 + 0.052271999418735504f;
                float _4520 = _4517 + 0.052271999418735504f;
                float _4521 = _4518 + 0.052271999418735504f;
                float _4522 = log2(_4519);
                float _4523 = log2(_4520);
                float _4524 = log2(_4521);
                float _4525 = _4522 * 0.07441160827875137f;
                float _4526 = _4523 * 0.07441160827875137f;
                float _4527 = _4524 * 0.07441160827875137f;
                float _4528 = _4525 + 0.3855369985103607f;
                float _4529 = _4526 + 0.3855369985103607f;
                float _4530 = _4527 + 0.3855369985103607f;
                float _4531 = _4504 * 5.367654800415039f;
                float _4532 = _4505 * 5.367654800415039f;
                float _4533 = _4506 * 5.367654800415039f;
                float _4534 = _4531 + 0.09280899912118912f;
                float _4535 = _4532 + 0.09280899912118912f;
                float _4536 = _4533 + 0.09280899912118912f;
                float _4537 = select(_4513, _4528, _4534);
                float _4538 = select(_4514, _4529, _4535);
                float _4539 = select(_4515, _4530, _4536);
                _4569 = _4537;
                _4570 = _4538;
                _4571 = _4539;
              } else {
                _4569 = _4504;
                _4570 = _4505;
                _4571 = _4506;
              }
            } else {
              bool _4541 = (_4504 <= 0.0031308000907301903f);
              bool _4542 = (_4505 <= 0.0031308000907301903f);
              bool _4543 = (_4506 <= 0.0031308000907301903f);
              float _4544 = _4504 * 12.920000076293945f;
              float _4545 = _4505 * 12.920000076293945f;
              float _4546 = _4506 * 12.920000076293945f;
              float _4547 = abs(_4504);
              float _4548 = abs(_4505);
              float _4549 = abs(_4506);
              float _4550 = log2(_4547);
              float _4551 = log2(_4548);
              float _4552 = log2(_4549);
              float _4553 = _4550 * 0.4166666567325592f;
              float _4554 = _4551 * 0.4166666567325592f;
              float _4555 = _4552 * 0.4166666567325592f;
              float _4556 = exp2(_4553);
              float _4557 = exp2(_4554);
              float _4558 = exp2(_4555);
              float _4559 = _4556 * 1.0549999475479126f;
              float _4560 = _4557 * 1.0549999475479126f;
              float _4561 = _4558 * 1.0549999475479126f;
              float _4562 = _4559 + -0.054999999701976776f;
              float _4563 = _4560 + -0.054999999701976776f;
              float _4564 = _4561 + -0.054999999701976776f;
              float _4565 = select(_4541, _4544, _4562);
              float _4566 = select(_4542, _4545, _4563);
              float _4567 = select(_4543, _4546, _4564);
              _4569 = _4565;
              _4570 = _4566;
              _4571 = _4567;
            }
          } else {
            _4569 = _4504;
            _4570 = _4505;
            _4571 = _4506;
          }
          float _4572 = (COM_352[6].InputLutSettings_000) * _4569;
          float _4573 = (COM_352[6].InputLutSettings_000) * _4570;
          float _4574 = (COM_352[6].InputLutSettings_000) * _4571;
          float _4576 = _4572 + (COM_352[6].InputLutSettings_004);
          float _4577 = _4573 + (COM_352[6].InputLutSettings_004);
          float _4578 = _4574 + (COM_352[6].InputLutSettings_004);
          float4 _4580 = t0[6u].SampleLevel(s0, float3(_4576, _4577, _4578), 0.0f);
          bool _4584 = (_4482 == 0);
          if (!_4584) {
            bool _4586 = (_4482 == 1);
            if (!_4586) {
              bool _4588 = (_4482 == 2);
              if (_4588) {
                bool _4590 = (_4580.x > 0.1496579945087433f);
                bool _4591 = (_4580.y > 0.1496579945087433f);
                bool _4592 = (_4580.z > 0.1496579945087433f);
                float _4593 = _4580.x + -0.3855369985103607f;
                float _4594 = _4580.y + -0.3855369985103607f;
                float _4595 = _4580.z + -0.3855369985103607f;
                float _4596 = _4593 * 13.438764572143555f;
                float _4597 = _4594 * 13.438764572143555f;
                float _4598 = _4595 * 13.438764572143555f;
                float _4599 = exp2(_4596);
                float _4600 = exp2(_4597);
                float _4601 = exp2(_4598);
                float _4602 = _4599 + -2.0f;
                float _4603 = _4600 + -2.0f;
                float _4604 = _4601 + -2.0f;
                float _4605 = _4602 * 0.17999999225139618f;
                float _4606 = _4603 * 0.17999999225139618f;
                float _4607 = _4604 * 0.17999999225139618f;
                float _4608 = _4580.x + -0.09280899912118912f;
                float _4609 = _4580.y + -0.09280899912118912f;
                float _4610 = _4580.z + -0.09280899912118912f;
                float _4611 = _4608 * 0.1863010972738266f;
                float _4612 = _4609 * 0.1863010972738266f;
                float _4613 = _4610 * 0.1863010972738266f;
                float _4614 = select(_4590, _4605, _4611);
                float _4615 = select(_4591, _4606, _4612);
                float _4616 = select(_4592, _4607, _4613);
                _4646 = _4614;
                _4647 = _4615;
                _4648 = _4616;
              } else {
                _4646 = _4580.x;
                _4647 = _4580.y;
                _4648 = _4580.z;
              }
            } else {
              bool _4618 = (_4580.x <= 0.040449999272823334f);
              bool _4619 = (_4580.y <= 0.040449999272823334f);
              bool _4620 = (_4580.z <= 0.040449999272823334f);
              float _4621 = _4580.x * 0.07739938050508499f;
              float _4622 = _4580.y * 0.07739938050508499f;
              float _4623 = _4580.z * 0.07739938050508499f;
              float _4624 = _4580.x + 0.054999999701976776f;
              float _4625 = _4580.y + 0.054999999701976776f;
              float _4626 = _4580.z + 0.054999999701976776f;
              float _4627 = _4624 * 0.9478673338890076f;
              float _4628 = _4625 * 0.9478673338890076f;
              float _4629 = _4626 * 0.9478673338890076f;
              float _4630 = abs(_4627);
              float _4631 = abs(_4628);
              float _4632 = abs(_4629);
              float _4633 = log2(_4630);
              float _4634 = log2(_4631);
              float _4635 = log2(_4632);
              float _4636 = _4633 * 2.4000000953674316f;
              float _4637 = _4634 * 2.4000000953674316f;
              float _4638 = _4635 * 2.4000000953674316f;
              float _4639 = exp2(_4636);
              float _4640 = exp2(_4637);
              float _4641 = exp2(_4638);
              float _4642 = select(_4618, _4621, _4639);
              float _4643 = select(_4619, _4622, _4640);
              float _4644 = select(_4620, _4623, _4641);
              _4646 = _4642;
              _4647 = _4643;
              _4648 = _4644;
            }
          } else {
            _4646 = _4580.x;
            _4647 = _4580.y;
            _4648 = _4580.z;
          }
          float _4649 = _4646 / _4503;
          float _4650 = _4647 / _4503;
          float _4651 = _4648 / _4503;
          _4653 = _4649;
          _4654 = _4650;
          _4655 = _4651;
        } else {
          _4653 = _3282;
          _4654 = _3283;
          _4655 = _3284;
        }
        float _4658 = (COM_352[6].InputLutSettings_008) * _4653;
        float _4659 = (COM_352[6].InputLutSettings_008) * _4654;
        float _4660 = (COM_352[6].InputLutSettings_008) * _4655;
        float _4661 = _4658 + _4467;
        float _4662 = _4659 + _4468;
        float _4663 = _4660 + _4469;
        _4665 = _4661;
        _4666 = _4662;
        _4667 = _4663;
      } else {
        _4665 = _4467;
        _4666 = _4468;
        _4667 = _4469;
      }
      bool _4670 = ((uint)COM_480 > (uint)7);
      if (_4670) {
        bool _4674 = ((COM_352[7].InputLutSettings_000) > 0.0f);
        if (_4674) {
          int _4678 = (COM_352[7].InputLutSettings_012) & 15;
          int _4679 = (uint)((int)(COM_352[7].InputLutSettings_012)) >> 4;
          int _4680 = _4679 & 15;
          bool _4681 = ((uint)_4678 < (uint)2);
          if (_4681) {
            float _4683 = max(_3282, _3283);
            float _4684 = max(_4683, _3284);
            float _4685 = max(_4684, 9.999999974752427e-07f);
            float _4686 = _4685 * 1.9047620296478271f;
            float _4687 = 5.809524059295654f - _4686;
            float _4688 = _4687 * _4685;
            float _4689 = _4688 + -0.42976200580596924f;
            float _4690 = _4689 * 0.25f;
            float _4691 = 1.0f - _4685;
            float _4692 = abs(_4691);
            bool _4693 = (_4692 < 0.5249999761581421f);
            float _4694 = saturate(_4685);
            float _4695 = select(_4693, _4690, _4694);
            float _4696 = _4695 / _4685;
            float _4697 = _4696 * _3282;
            float _4698 = _4696 * _3283;
            float _4699 = _4696 * _3284;
            _4701 = _4696;
            _4702 = _4697;
            _4703 = _4698;
            _4704 = _4699;
          } else {
            _4701 = 1.0f;
            _4702 = _3282;
            _4703 = _3283;
            _4704 = _3284;
          }
          bool _4705 = (_4678 == 0);
          if (!_4705) {
            bool _4707 = (_4678 == 1);
            if (!_4707) {
              bool _4709 = (_4678 == 2);
              if (_4709) {
                bool _4711 = (_4702 > 0.010591000318527222f);
                bool _4712 = (_4703 > 0.010591000318527222f);
                bool _4713 = (_4704 > 0.010591000318527222f);
                float _4714 = _4702 * 5.555555820465088f;
                float _4715 = _4703 * 5.555555820465088f;
                float _4716 = _4704 * 5.555555820465088f;
                float _4717 = _4714 + 0.052271999418735504f;
                float _4718 = _4715 + 0.052271999418735504f;
                float _4719 = _4716 + 0.052271999418735504f;
                float _4720 = log2(_4717);
                float _4721 = log2(_4718);
                float _4722 = log2(_4719);
                float _4723 = _4720 * 0.07441160827875137f;
                float _4724 = _4721 * 0.07441160827875137f;
                float _4725 = _4722 * 0.07441160827875137f;
                float _4726 = _4723 + 0.3855369985103607f;
                float _4727 = _4724 + 0.3855369985103607f;
                float _4728 = _4725 + 0.3855369985103607f;
                float _4729 = _4702 * 5.367654800415039f;
                float _4730 = _4703 * 5.367654800415039f;
                float _4731 = _4704 * 5.367654800415039f;
                float _4732 = _4729 + 0.09280899912118912f;
                float _4733 = _4730 + 0.09280899912118912f;
                float _4734 = _4731 + 0.09280899912118912f;
                float _4735 = select(_4711, _4726, _4732);
                float _4736 = select(_4712, _4727, _4733);
                float _4737 = select(_4713, _4728, _4734);
                _4767 = _4735;
                _4768 = _4736;
                _4769 = _4737;
              } else {
                _4767 = _4702;
                _4768 = _4703;
                _4769 = _4704;
              }
            } else {
              bool _4739 = (_4702 <= 0.0031308000907301903f);
              bool _4740 = (_4703 <= 0.0031308000907301903f);
              bool _4741 = (_4704 <= 0.0031308000907301903f);
              float _4742 = _4702 * 12.920000076293945f;
              float _4743 = _4703 * 12.920000076293945f;
              float _4744 = _4704 * 12.920000076293945f;
              float _4745 = abs(_4702);
              float _4746 = abs(_4703);
              float _4747 = abs(_4704);
              float _4748 = log2(_4745);
              float _4749 = log2(_4746);
              float _4750 = log2(_4747);
              float _4751 = _4748 * 0.4166666567325592f;
              float _4752 = _4749 * 0.4166666567325592f;
              float _4753 = _4750 * 0.4166666567325592f;
              float _4754 = exp2(_4751);
              float _4755 = exp2(_4752);
              float _4756 = exp2(_4753);
              float _4757 = _4754 * 1.0549999475479126f;
              float _4758 = _4755 * 1.0549999475479126f;
              float _4759 = _4756 * 1.0549999475479126f;
              float _4760 = _4757 + -0.054999999701976776f;
              float _4761 = _4758 + -0.054999999701976776f;
              float _4762 = _4759 + -0.054999999701976776f;
              float _4763 = select(_4739, _4742, _4760);
              float _4764 = select(_4740, _4743, _4761);
              float _4765 = select(_4741, _4744, _4762);
              _4767 = _4763;
              _4768 = _4764;
              _4769 = _4765;
            }
          } else {
            _4767 = _4702;
            _4768 = _4703;
            _4769 = _4704;
          }
          float _4770 = (COM_352[7].InputLutSettings_000) * _4767;
          float _4771 = (COM_352[7].InputLutSettings_000) * _4768;
          float _4772 = (COM_352[7].InputLutSettings_000) * _4769;
          float _4774 = _4770 + (COM_352[7].InputLutSettings_004);
          float _4775 = _4771 + (COM_352[7].InputLutSettings_004);
          float _4776 = _4772 + (COM_352[7].InputLutSettings_004);
          float4 _4778 = t0[7u].SampleLevel(s0, float3(_4774, _4775, _4776), 0.0f);
          bool _4782 = (_4680 == 0);
          if (!_4782) {
            bool _4784 = (_4680 == 1);
            if (!_4784) {
              bool _4786 = (_4680 == 2);
              if (_4786) {
                bool _4788 = (_4778.x > 0.1496579945087433f);
                bool _4789 = (_4778.y > 0.1496579945087433f);
                bool _4790 = (_4778.z > 0.1496579945087433f);
                float _4791 = _4778.x + -0.3855369985103607f;
                float _4792 = _4778.y + -0.3855369985103607f;
                float _4793 = _4778.z + -0.3855369985103607f;
                float _4794 = _4791 * 13.438764572143555f;
                float _4795 = _4792 * 13.438764572143555f;
                float _4796 = _4793 * 13.438764572143555f;
                float _4797 = exp2(_4794);
                float _4798 = exp2(_4795);
                float _4799 = exp2(_4796);
                float _4800 = _4797 + -2.0f;
                float _4801 = _4798 + -2.0f;
                float _4802 = _4799 + -2.0f;
                float _4803 = _4800 * 0.17999999225139618f;
                float _4804 = _4801 * 0.17999999225139618f;
                float _4805 = _4802 * 0.17999999225139618f;
                float _4806 = _4778.x + -0.09280899912118912f;
                float _4807 = _4778.y + -0.09280899912118912f;
                float _4808 = _4778.z + -0.09280899912118912f;
                float _4809 = _4806 * 0.1863010972738266f;
                float _4810 = _4807 * 0.1863010972738266f;
                float _4811 = _4808 * 0.1863010972738266f;
                float _4812 = select(_4788, _4803, _4809);
                float _4813 = select(_4789, _4804, _4810);
                float _4814 = select(_4790, _4805, _4811);
                _4844 = _4812;
                _4845 = _4813;
                _4846 = _4814;
              } else {
                _4844 = _4778.x;
                _4845 = _4778.y;
                _4846 = _4778.z;
              }
            } else {
              bool _4816 = (_4778.x <= 0.040449999272823334f);
              bool _4817 = (_4778.y <= 0.040449999272823334f);
              bool _4818 = (_4778.z <= 0.040449999272823334f);
              float _4819 = _4778.x * 0.07739938050508499f;
              float _4820 = _4778.y * 0.07739938050508499f;
              float _4821 = _4778.z * 0.07739938050508499f;
              float _4822 = _4778.x + 0.054999999701976776f;
              float _4823 = _4778.y + 0.054999999701976776f;
              float _4824 = _4778.z + 0.054999999701976776f;
              float _4825 = _4822 * 0.9478673338890076f;
              float _4826 = _4823 * 0.9478673338890076f;
              float _4827 = _4824 * 0.9478673338890076f;
              float _4828 = abs(_4825);
              float _4829 = abs(_4826);
              float _4830 = abs(_4827);
              float _4831 = log2(_4828);
              float _4832 = log2(_4829);
              float _4833 = log2(_4830);
              float _4834 = _4831 * 2.4000000953674316f;
              float _4835 = _4832 * 2.4000000953674316f;
              float _4836 = _4833 * 2.4000000953674316f;
              float _4837 = exp2(_4834);
              float _4838 = exp2(_4835);
              float _4839 = exp2(_4836);
              float _4840 = select(_4816, _4819, _4837);
              float _4841 = select(_4817, _4820, _4838);
              float _4842 = select(_4818, _4821, _4839);
              _4844 = _4840;
              _4845 = _4841;
              _4846 = _4842;
            }
          } else {
            _4844 = _4778.x;
            _4845 = _4778.y;
            _4846 = _4778.z;
          }
          float _4847 = _4844 / _4701;
          float _4848 = _4845 / _4701;
          float _4849 = _4846 / _4701;
          _4851 = _4847;
          _4852 = _4848;
          _4853 = _4849;
        } else {
          _4851 = _3282;
          _4852 = _3283;
          _4853 = _3284;
        }
        float _4856 = (COM_352[7].InputLutSettings_008) * _4851;
        float _4857 = (COM_352[7].InputLutSettings_008) * _4852;
        float _4858 = (COM_352[7].InputLutSettings_008) * _4853;
        float _4859 = _4856 + _4665;
        float _4860 = _4857 + _4666;
        float _4861 = _4858 + _4667;
        _4863 = _4859;
        _4864 = _4860;
        _4865 = _4861;
      } else {
        _4863 = _4665;
        _4864 = _4666;
        _4865 = _4667;
      }
    } else {
      _4863 = _3282;
      _4864 = _3283;
      _4865 = _3284;
    }
  } else {
    _4863 = _3282;
    _4864 = _3283;
    _4865 = _3284;
  }
  bool _4868 = (COM_500 == 0);
  bool _4870 = (COM_508 == 1);
  bool _4871 = _4868 && _4870;
  if (_4871) {
    float _4873 = _4863 * 0.6274020075798035f;
    float _4874 = mad(0.3292919993400574f, _4864, _4873);
    float _4875 = mad(0.04330600053071976f, _4865, _4874);
    float _4876 = _4863 * 0.06909500062465668f;
    float _4877 = mad(0.919543981552124f, _4864, _4876);
    float _4878 = mad(0.011359999887645245f, _4865, _4877);
    float _4879 = _4863 * 0.016394000500440598f;
    float _4880 = mad(0.08802799880504608f, _4864, _4879);
    float _4881 = mad(0.8955780267715454f, _4865, _4880);
    _4883 = _4875;
    _4884 = _4878;
    _4885 = _4881;
  } else {
    _4883 = _4863;
    _4884 = _4864;
    _4885 = _4865;
  }
  int _4886 = asint(_4883);
  int _4887 = asint(_4884);
  int _4888 = asint(_4885);
  uint _4889 = _4886 + 65536u;
  uint _4890 = _4887 + 65536u;
  uint _4891 = _4888 + 131072u;
  float _4892 = asfloat(_4889);
  float _4893 = asfloat(_4890);
  float _4894 = asfloat(_4891);
  u0[int3((uint)(SV_DispatchThreadID.x), (uint)(SV_DispatchThreadID.y), (uint)(SV_DispatchThreadID.z))] = float4(_4892, _4893, _4894, 0.0f);
}
