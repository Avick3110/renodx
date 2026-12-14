// Cyberpunk 2077 2.5: LUT builder ACES lowbit, vanilla 1:1 baseline (no RenoDX changes).
// 0xE2D941F2 cs_6_0, decompiled from the game bytecode with RenoDX decomp.exe;
// original bytecode and raw decompiler output live outside src/ in tmp/cp2077/original/ (0xE2D941F2.cs.cso, 0xE2D941F2.cs_6_0.hlsl).
// Decompiler fixes (a rewritten line keeps the decompiler version as a comment above it):
//   - decomp.exe aborts on this shader ("Unexpected dynamic cbuffer offset"). It was decompiled from a reassembled copy whose 36 dynamic CBufferLoadLegacy row indices (idx+8/9/10) were replaced by their constant bases (tmp/cp2077/aces/); those reads are restored here as cb6_008[idx + k] (float4[10] at c8: the STonemappingACES spline coefficients, read dynamically by the original), and the row-index uints the decompiler kept are commented out
//   - cb6_040yzw: unused padding member so the cbuffer keeps its original 656-byte size (the flat fallback layout ends at c040.x)

struct STonemappingACES {
  float4 STonemappingACES_000[10];
  float2 STonemappingACES_160;
  float2 STonemappingACES_168;
  float2 STonemappingACES_176;
  float2 STonemappingACES_184;
  float2 STonemappingACES_192;
  float2 STonemappingACES_200;
  float3 STonemappingACES_208[3];
  float3 STonemappingACES_244[3];
  float2 STonemappingACES_280;
  float STonemappingACES_288;
  float STonemappingACES_292;
  float STonemappingACES_296;
  float STonemappingACES_300;
  float STonemappingACES_304;
  float STonemappingACES_308;
  float STonemappingACES_312;
  float3 STonemappingACES_316;
};


Texture3D<float4> t0[8] : register(t0);

RWTexture3D<float4> u0 : register(u0);

cbuffer cb6 : register(b6) {
  float cb6_000x : packoffset(c000.x);
  float cb6_000y : packoffset(c000.y);
  float cb6_000z : packoffset(c000.z);
  float cb6_001x : packoffset(c001.x);
  float cb6_001y : packoffset(c001.y);
  float cb6_001z : packoffset(c001.z);
  float cb6_002x : packoffset(c002.x);
  float cb6_002y : packoffset(c002.y);
  float cb6_002z : packoffset(c002.z);
  float cb6_003x : packoffset(c003.x);
  float cb6_003y : packoffset(c003.y);
  float cb6_003z : packoffset(c003.z);
  float cb6_003w : packoffset(c003.w);
  float cb6_004x : packoffset(c004.x);
  float cb6_004y : packoffset(c004.y);
  float cb6_004z : packoffset(c004.z);
  float cb6_004w : packoffset(c004.w);
  float cb6_005x : packoffset(c005.x);
  float cb6_005y : packoffset(c005.y);
  float cb6_005z : packoffset(c005.z);
  float cb6_005w : packoffset(c005.w);
  float cb6_006x : packoffset(c006.x);
  float cb6_006y : packoffset(c006.y);
  float cb6_006z : packoffset(c006.z);
  float cb6_006w : packoffset(c006.w);
  float cb6_007x : packoffset(c007.x);
  float cb6_007y : packoffset(c007.y);
  float cb6_007z : packoffset(c007.z);
  // float cb6_008x : packoffset(c008.x);
  float4 cb6_008[10] : packoffset(c008.x);
  // float cb6_008y : packoffset(c008.y);
  // float cb6_009x : packoffset(c009.x);
  // float cb6_009y : packoffset(c009.y);
  // float cb6_010x : packoffset(c010.x);
  // float cb6_010y : packoffset(c010.y);
  float cb6_018x : packoffset(c018.x);
  float cb6_018y : packoffset(c018.y);
  float cb6_018z : packoffset(c018.z);
  float cb6_019x : packoffset(c019.x);
  float cb6_019y : packoffset(c019.y);
  float cb6_019z : packoffset(c019.z);
  float cb6_019w : packoffset(c019.w);
  float cb6_021x : packoffset(c021.x);
  float cb6_021y : packoffset(c021.y);
  float cb6_021z : packoffset(c021.z);
  float cb6_022x : packoffset(c022.x);
  float cb6_022y : packoffset(c022.y);
  float cb6_022z : packoffset(c022.z);
  float cb6_023x : packoffset(c023.x);
  float cb6_023y : packoffset(c023.y);
  float cb6_023z : packoffset(c023.z);
  float cb6_024x : packoffset(c024.x);
  float cb6_024y : packoffset(c024.y);
  float cb6_024z : packoffset(c024.z);
  float cb6_025x : packoffset(c025.x);
  float cb6_025y : packoffset(c025.y);
  float cb6_025z : packoffset(c025.z);
  float cb6_026x : packoffset(c026.x);
  float cb6_026y : packoffset(c026.y);
  float cb6_026z : packoffset(c026.z);
  float cb6_027x : packoffset(c027.x);
  float cb6_027y : packoffset(c027.y);
  float cb6_027z : packoffset(c027.z);
  float cb6_027w : packoffset(c027.w);
  float cb6_028x : packoffset(c028.x);
  float cb6_028y : packoffset(c028.y);
  float cb6_028z : packoffset(c028.z);
  float cb6_028w : packoffset(c028.w);
  float cb6_030x : packoffset(c030.x);
  float cb6_030y : packoffset(c030.y);
  float cb6_030z : packoffset(c030.z);
  int cb6_030w : packoffset(c030.w);
  float cb6_031x : packoffset(c031.x);
  float cb6_031y : packoffset(c031.y);
  float cb6_031z : packoffset(c031.z);
  int cb6_031w : packoffset(c031.w);
  float cb6_032x : packoffset(c032.x);
  float cb6_032y : packoffset(c032.y);
  float cb6_032z : packoffset(c032.z);
  int cb6_032w : packoffset(c032.w);
  float cb6_033x : packoffset(c033.x);
  float cb6_033y : packoffset(c033.y);
  float cb6_033z : packoffset(c033.z);
  int cb6_033w : packoffset(c033.w);
  float cb6_034x : packoffset(c034.x);
  float cb6_034y : packoffset(c034.y);
  float cb6_034z : packoffset(c034.z);
  int cb6_034w : packoffset(c034.w);
  float cb6_035x : packoffset(c035.x);
  float cb6_035y : packoffset(c035.y);
  float cb6_035z : packoffset(c035.z);
  int cb6_035w : packoffset(c035.w);
  float cb6_036x : packoffset(c036.x);
  float cb6_036y : packoffset(c036.y);
  float cb6_036z : packoffset(c036.z);
  int cb6_036w : packoffset(c036.w);
  float cb6_037x : packoffset(c037.x);
  float cb6_037y : packoffset(c037.y);
  float cb6_037z : packoffset(c037.z);
  int cb6_037w : packoffset(c037.w);
  int cb6_038x : packoffset(c038.x);
  int cb6_038y : packoffset(c038.y);
  float cb6_038z : packoffset(c038.z);
  float cb6_038w : packoffset(c038.w);
  int cb6_039y : packoffset(c039.y);
  float cb6_039z : packoffset(c039.z);
  int cb6_039w : packoffset(c039.w);
  float cb6_040x : packoffset(c040.x);
  float3 cb6_040yzw : packoffset(c040.y);  // decompiler fix: unused padding, restores the original 656-byte cbuffer size
};

SamplerState s0 : register(s0);

static const float _global_0[6] = { -4.0f, -4.0f, -3.157376527786255f, -0.48524999618530273f, 1.847732424736023f, 1.847732424736023f };
static const float _global_1[6] = { -0.7185482382774353f, 2.0810306072235107f, 3.668124198913574f, 4.0f, 4.0f, 4.0f };
static const float _global_2[27] = { 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, 1.0f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 1.0f, 0.0f, 1.0f, 0.0f, 0.0f, 1.0f, 0.0f, 1.0f, 1.0f, 1.0f, 1.0f, 1.0f, 1.0f, 1.0f };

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
  uint _12 = (int)(cb6_038y) + -1u;
  float _13 = float((uint)_12);
  float _14 = _7 / _13;
  float _15 = _8 / _13;
  float _16 = _9 / _13;
  float _19 = _14 - cb6_038w;
  float _20 = _15 - cb6_038w;
  float _21 = _16 - cb6_038w;
  float _23 = _19 / cb6_038z;
  float _24 = _20 / cb6_038z;
  float _25 = _21 / cb6_038z;
  float _26 = exp2(_23);
  float _27 = exp2(_24);
  float _28 = exp2(_25);
  float _33 = cb6_006w - cb6_005w;
  float _34 = 1.0f - cb6_006w;
  float _35 = _26 / cb6_005w;
  float _36 = _27 / cb6_005w;
  float _37 = _28 / cb6_005w;
  float _42 = 1.0f - cb6_004x;
  float _43 = 1.0f - cb6_004y;
  float _44 = 1.0f - cb6_004z;
  float _45 = _42 * _35;
  float _46 = _43 * _36;
  float _47 = _44 * _37;
  float _48 = _45 + cb6_004x;
  float _49 = _46 + cb6_004y;
  float _50 = _47 + cb6_004z;
  float _51 = _26 - cb6_005w;
  float _52 = _27 - cb6_005w;
  float _53 = _28 - cb6_005w;
  float _54 = _51 / _33;
  float _55 = _52 / _33;
  float _56 = _53 / _33;
  float _60 = cb6_005x + 1.0f;
  float _61 = cb6_005y + 1.0f;
  float _62 = cb6_005z + 1.0f;
  float _63 = _54 * _33;
  float _64 = _63 * _60;
  float _65 = _55 * _33;
  float _66 = _65 * _61;
  float _67 = _56 * _33;
  float _68 = _67 * _62;
  float _69 = _64 + cb6_005w;
  float _70 = _66 + cb6_005w;
  float _71 = _68 + cb6_005w;
  float _72 = _26 - cb6_006w;
  float _73 = _27 - cb6_006w;
  float _74 = _28 - cb6_006w;
  float _75 = _72 / _34;
  float _76 = _73 / _34;
  float _77 = _74 / _34;
  float _81 = cb6_006x + 1.0f;
  float _82 = cb6_006y + 1.0f;
  float _83 = cb6_006z + 1.0f;
  float _84 = _75 * _34;
  float _85 = _84 * _81;
  float _86 = _76 * _34;
  float _87 = _86 * _82;
  float _88 = _77 * _34;
  float _89 = _88 * _83;
  float _90 = _85 + cb6_006w;
  float _91 = _87 + cb6_006w;
  float _92 = _89 + cb6_006w;
  bool _93 = (_26 < cb6_005w);
  bool _94 = (_27 < cb6_005w);
  bool _95 = (_28 < cb6_005w);
  float _96 = float((bool)_93);
  float _97 = float((bool)_94);
  float _98 = float((bool)_95);
  float _99 = _96 * cb6_005w;
  float _100 = _99 * _48;
  float _101 = _97 * cb6_005w;
  float _102 = _101 * _49;
  float _103 = _98 * cb6_005w;
  float _104 = _103 * _50;
  bool _105 = (_26 >= cb6_005w);
  bool _106 = (_27 >= cb6_005w);
  bool _107 = (_28 >= cb6_005w);
  bool _108 = (_26 <= cb6_006w);
  bool _109 = (_27 <= cb6_006w);
  bool _110 = (_28 <= cb6_006w);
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
  bool _123 = (_26 > cb6_006w);
  bool _124 = (_27 > cb6_006w);
  bool _125 = (_28 > cb6_006w);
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
  float _150 = _147 * cb6_000x;
  float _151 = _148 * cb6_000y;
  float _152 = _149 * cb6_000z;
  float _153 = _150 + _132;
  float _154 = _151 + _133;
  float _155 = _152 + _134;
  float _156 = _153 * cb6_002x;
  float _157 = _154 * cb6_002y;
  float _158 = _155 * cb6_002z;
  float _163 = _156 + cb6_003x;
  float _164 = _157 + cb6_003y;
  float _165 = _158 + cb6_003z;
  float _166 = max(_163, 0.0f);
  float _167 = max(_164, 0.0f);
  float _168 = max(_165, 0.0f);
  float _169 = log2(_166);
  float _170 = log2(_167);
  float _171 = log2(_168);
  float _172 = _169 * cb6_001x;
  float _173 = _170 * cb6_001y;
  float _174 = _171 * cb6_001z;
  float _175 = exp2(_172);
  float _176 = exp2(_173);
  float _177 = exp2(_174);
  float _179 = _175 - cb6_004w;
  float _180 = _176 - cb6_004w;
  float _181 = _177 - cb6_004w;
  float _184 = _179 * cb6_007x;
  float _185 = _180 * cb6_007x;
  float _186 = _181 * cb6_007x;
  float _187 = _184 + cb6_004w;
  float _188 = _185 + cb6_004w;
  float _189 = _186 + cb6_004w;
  float _191 = sin(cb6_007z);
  float _192 = cos(cb6_007z);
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
  float _226 = 1.0f - cb6_007y;
  float _227 = _226 * 0.29899999499320984f;
  float _228 = _227 + cb6_007y;
  float _229 = _226 * 0.5870000123977661f;
  float _230 = _229 + cb6_007y;
  float _231 = _226 * 0.11400000005960464f;
  float _232 = _231 + cb6_007y;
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
  float _267 = cb6_003w + _259;
  float _268 = cb6_003w + _262;
  float _269 = cb6_003w + _265;
  bool _272 = (cb6_039y != 1);
  bool _274 = (cb6_038x == 0);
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
  float _1930;
  float _1963;
  float _1975;
  float _2014;
  float _2093;
  float _2152;
  float _2211;
  float _2332;
  float _2427;
  float _2609;
  float _2704;
  float _2799;
  float _2800;
  float _2801;
  float _2854;
  float _2855;
  float _2856;
  float _2869;
  float _2870;
  float _2871;
  float _2894;
  float _2895;
  float _2896;
  float _3156;
  float _3157;
  float _3158;
  float _3201;
  float _3202;
  float _3203;
  float _3204;
  float _3267;
  float _3268;
  float _3269;
  float _3344;
  float _3345;
  float _3346;
  float _3351;
  float _3352;
  float _3353;
  float _3392;
  float _3393;
  float _3394;
  float _3395;
  float _3458;
  float _3459;
  float _3460;
  float _3535;
  float _3536;
  float _3537;
  float _3542;
  float _3543;
  float _3544;
  float _3554;
  float _3555;
  float _3556;
  float _3590;
  float _3591;
  float _3592;
  float _3593;
  float _3656;
  float _3657;
  float _3658;
  float _3733;
  float _3734;
  float _3735;
  float _3740;
  float _3741;
  float _3742;
  float _3752;
  float _3753;
  float _3754;
  float _3788;
  float _3789;
  float _3790;
  float _3791;
  float _3854;
  float _3855;
  float _3856;
  float _3931;
  float _3932;
  float _3933;
  float _3938;
  float _3939;
  float _3940;
  float _3950;
  float _3951;
  float _3952;
  float _3986;
  float _3987;
  float _3988;
  float _3989;
  float _4052;
  float _4053;
  float _4054;
  float _4129;
  float _4130;
  float _4131;
  float _4136;
  float _4137;
  float _4138;
  float _4148;
  float _4149;
  float _4150;
  float _4184;
  float _4185;
  float _4186;
  float _4187;
  float _4250;
  float _4251;
  float _4252;
  float _4327;
  float _4328;
  float _4329;
  float _4334;
  float _4335;
  float _4336;
  float _4346;
  float _4347;
  float _4348;
  float _4382;
  float _4383;
  float _4384;
  float _4385;
  float _4448;
  float _4449;
  float _4450;
  float _4525;
  float _4526;
  float _4527;
  float _4532;
  float _4533;
  float _4534;
  float _4544;
  float _4545;
  float _4546;
  float _4580;
  float _4581;
  float _4582;
  float _4583;
  float _4646;
  float _4647;
  float _4648;
  float _4723;
  float _4724;
  float _4725;
  float _4730;
  float _4731;
  float _4732;
  float _4742;
  float _4743;
  float _4744;
  float _4762;
  float _4763;
  float _4764;
  if (!_275) {
    bool _279 = (cb6_030x > 0.0f);
    if (_279) {
      int _283 = cb6_030w & 15;
      int _284 = (uint)((int)(cb6_030w)) >> 4;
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
      float _375 = cb6_030x * _372;
      float _376 = cb6_030x * _373;
      float _377 = cb6_030x * _374;
      float _379 = _375 + cb6_030y;
      float _380 = _376 + cb6_030y;
      float _381 = _377 + cb6_030y;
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
    float _461 = cb6_030z * _456;
    float _462 = cb6_030z * _457;
    float _463 = cb6_030z * _458;
    bool _466 = ((uint)cb6_038x > (uint)1);
    if (_466) {
      bool _470 = (cb6_031x > 0.0f);
      if (_470) {
        int _474 = cb6_031w & 15;
        int _475 = (uint)((int)(cb6_031w)) >> 4;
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
        float _566 = cb6_031x * _563;
        float _567 = cb6_031x * _564;
        float _568 = cb6_031x * _565;
        float _570 = _566 + cb6_031y;
        float _571 = _567 + cb6_031y;
        float _572 = _568 + cb6_031y;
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
      float _652 = cb6_031z * _647;
      float _653 = cb6_031z * _648;
      float _654 = cb6_031z * _649;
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
    bool _664 = ((uint)cb6_038x > (uint)2);
    if (_664) {
      bool _668 = (cb6_032x > 0.0f);
      if (_668) {
        int _672 = cb6_032w & 15;
        int _673 = (uint)((int)(cb6_032w)) >> 4;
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
        float _764 = cb6_032x * _761;
        float _765 = cb6_032x * _762;
        float _766 = cb6_032x * _763;
        float _768 = _764 + cb6_032y;
        float _769 = _765 + cb6_032y;
        float _770 = _766 + cb6_032y;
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
      float _850 = cb6_032z * _845;
      float _851 = cb6_032z * _846;
      float _852 = cb6_032z * _847;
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
    bool _862 = ((uint)cb6_038x > (uint)3);
    if (_862) {
      bool _866 = (cb6_033x > 0.0f);
      if (_866) {
        int _870 = cb6_033w & 15;
        int _871 = (uint)((int)(cb6_033w)) >> 4;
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
        float _962 = cb6_033x * _959;
        float _963 = cb6_033x * _960;
        float _964 = cb6_033x * _961;
        float _966 = _962 + cb6_033y;
        float _967 = _963 + cb6_033y;
        float _968 = _964 + cb6_033y;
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
      float _1048 = cb6_033z * _1043;
      float _1049 = cb6_033z * _1044;
      float _1050 = cb6_033z * _1045;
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
    bool _1060 = ((uint)cb6_038x > (uint)4);
    if (_1060) {
      bool _1064 = (cb6_034x > 0.0f);
      if (_1064) {
        int _1068 = cb6_034w & 15;
        int _1069 = (uint)((int)(cb6_034w)) >> 4;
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
        float _1160 = cb6_034x * _1157;
        float _1161 = cb6_034x * _1158;
        float _1162 = cb6_034x * _1159;
        float _1164 = _1160 + cb6_034y;
        float _1165 = _1161 + cb6_034y;
        float _1166 = _1162 + cb6_034y;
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
      float _1246 = cb6_034z * _1241;
      float _1247 = cb6_034z * _1242;
      float _1248 = cb6_034z * _1243;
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
    bool _1258 = ((uint)cb6_038x > (uint)5);
    if (_1258) {
      bool _1262 = (cb6_035x > 0.0f);
      if (_1262) {
        int _1266 = cb6_035w & 15;
        int _1267 = (uint)((int)(cb6_035w)) >> 4;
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
        float _1358 = cb6_035x * _1355;
        float _1359 = cb6_035x * _1356;
        float _1360 = cb6_035x * _1357;
        float _1362 = _1358 + cb6_035y;
        float _1363 = _1359 + cb6_035y;
        float _1364 = _1360 + cb6_035y;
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
      float _1444 = cb6_035z * _1439;
      float _1445 = cb6_035z * _1440;
      float _1446 = cb6_035z * _1441;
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
    bool _1456 = ((uint)cb6_038x > (uint)6);
    if (_1456) {
      bool _1460 = (cb6_036x > 0.0f);
      if (_1460) {
        int _1464 = cb6_036w & 15;
        int _1465 = (uint)((int)(cb6_036w)) >> 4;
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
        float _1556 = cb6_036x * _1553;
        float _1557 = cb6_036x * _1554;
        float _1558 = cb6_036x * _1555;
        float _1560 = _1556 + cb6_036y;
        float _1561 = _1557 + cb6_036y;
        float _1562 = _1558 + cb6_036y;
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
      float _1642 = cb6_036z * _1637;
      float _1643 = cb6_036z * _1638;
      float _1644 = cb6_036z * _1639;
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
    bool _1654 = ((uint)cb6_038x > (uint)7);
    if (_1654) {
      bool _1658 = (cb6_037x > 0.0f);
      if (_1658) {
        int _1662 = cb6_037w & 15;
        int _1663 = (uint)((int)(cb6_037w)) >> 4;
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
        float _1754 = cb6_037x * _1751;
        float _1755 = cb6_037x * _1752;
        float _1756 = cb6_037x * _1753;
        float _1758 = _1754 + cb6_037y;
        float _1759 = _1755 + cb6_037y;
        float _1760 = _1756 + cb6_037y;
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
      float _1840 = cb6_037z * _1835;
      float _1841 = cb6_037z * _1836;
      float _1842 = cb6_037z * _1837;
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
  float _1852 = cb6_039z * _1847;
  float _1853 = cb6_039z * _1848;
  float _1854 = cb6_039z * _1849;
  float _1855 = _1852 * 0.41239088773727417f;
  float _1856 = mad(0.35758429765701294f, _1853, _1855);
  float _1857 = mad(0.18048083782196045f, _1854, _1856);
  float _1858 = _1852 * 0.21263906359672546f;
  float _1859 = mad(0.7151685953140259f, _1853, _1858);
  float _1860 = mad(0.07219233363866806f, _1854, _1859);
  float _1861 = _1852 * 0.019330820068717003f;
  float _1862 = mad(0.11919472366571426f, _1853, _1861);
  float _1863 = mad(0.9505323171615601f, _1854, _1862);
  float _1864 = _1857 * 1.0130300521850586f;
  float _1865 = mad(0.006105309817939997f, _1860, _1864);
  float _1866 = mad(-0.014971000142395496f, _1863, _1865);
  float _1867 = _1857 * 0.007698229979723692f;
  float _1868 = mad(0.9981650114059448f, _1860, _1867);
  float _1869 = mad(-0.005032029934227467f, _1863, _1868);
  float _1870 = _1857 * -0.0028413101099431515f;
  float _1871 = mad(0.004685159772634506f, _1860, _1870);
  float _1872 = mad(0.9245070219039917f, _1863, _1871);
  float _1873 = _1866 * 1.0498110055923462f;
  float _1874 = mad(-0.0f, _1869, _1873);
  float _1875 = mad(-9.747999865794554e-05f, _1872, _1874);
  float _1876 = _1866 * -0.495902955532074f;
  float _1877 = mad(1.3733129501342773f, _1869, _1876);
  float _1878 = mad(0.09824003279209137f, _1872, _1877);
  float _1879 = _1866 * 3.999999975690116e-08f;
  float _1880 = mad(-0.0f, _1869, _1879);
  float _1881 = mad(0.9912521243095398f, _1872, _1880);
  float _1882 = max(_1878, _1881);
  float _1883 = max(_1875, _1882);
  float _1884 = max(_1883, 1.0000000116860974e-07f);
  float _1885 = min(_1878, _1881);
  float _1886 = min(_1875, _1885);
  float _1887 = max(_1886, 1.0000000116860974e-07f);
  float _1888 = _1884 - _1887;
  float _1889 = max(_1883, 0.009999999776482582f);
  float _1890 = _1888 / _1889;
  float _1891 = _1881 - _1878;
  float _1892 = _1891 * _1881;
  float _1893 = _1878 - _1875;
  float _1894 = _1893 * _1878;
  float _1895 = _1892 + _1894;
  float _1896 = _1875 - _1881;
  float _1897 = _1896 * _1875;
  float _1898 = _1895 + _1897;
  float _1899 = sqrt(_1898);
  float _1900 = _1899 * 1.75f;
  float _1901 = _1878 + _1875;
  float _1902 = _1901 + _1881;
  float _1903 = _1902 + _1900;
  float _1904 = _1903 * 0.3333333432674408f;
  float _1905 = _1890 + -0.4000000059604645f;
  float _1906 = _1905 * 5.0f;
  float _1907 = _1905 * 2.5f;
  float _1908 = abs(_1907);
  float _1909 = 1.0f - _1908;
  float _1910 = max(_1909, 0.0f);
  bool _1911 = (_1906 > 0.0f);
  bool _1912 = (_1906 < 0.0f);
  int _1913 = (int)(uint)(_1911);
  int _1914 = (int)(uint)(_1912);
  int _1915 = _1913 - _1914;
  float _1916 = float((int)(_1915));
  float _1917 = _1910 * _1910;
  float _1918 = 1.0f - _1917;
  float _1919 = _1916 * _1918;
  float _1920 = _1919 + 1.0f;
  float _1921 = _1920 * 0.02500000037252903f;
  bool _1922 = !(_1904 <= 0.0533333346247673f);
  if (_1922) {
    bool _1924 = !(_1904 >= 0.1599999964237213f);
    if (_1924) {
      float _1926 = 0.23999999463558197f / _1903;
      float _1927 = _1926 + -0.5f;
      float _1928 = _1927 * _1921;
      _1930 = _1928;
    } else {
      _1930 = 0.0f;
    }
  } else {
    _1930 = _1921;
  }
  float _1931 = _1930 + 1.0f;
  float _1932 = _1931 * _1875;
  float _1933 = _1931 * _1878;
  float _1934 = _1931 * _1881;
  bool _1935 = (_1932 == _1933);
  bool _1936 = (_1933 == _1934);
  bool _1937 = _1935 && _1936;
  if (!_1937) {
    float _1939 = _1932 * 2.0f;
    float _1940 = _1939 - _1933;
    float _1941 = _1940 - _1934;
    float _1942 = _1878 - _1881;
    float _1943 = _1942 * 1.7320507764816284f;
    float _1944 = _1943 * _1931;
    float _1945 = _1944 / _1941;
    float _1946 = atan(_1945);
    float _1947 = _1946 + 3.1415927410125732f;
    float _1948 = _1946 + -3.1415927410125732f;
    bool _1949 = (_1941 < 0.0f);
    bool _1950 = (_1941 == 0.0f);
    bool _1951 = (_1944 >= 0.0f);
    bool _1952 = (_1944 < 0.0f);
    bool _1953 = _1951 && _1949;
    float _1954 = select(_1953, _1947, _1946);
    bool _1955 = _1952 && _1949;
    float _1956 = select(_1955, _1948, _1954);
    bool _1957 = _1952 && _1950;
    bool _1958 = _1951 && _1950;
    float _1959 = _1956 * 57.2957763671875f;
    float _1960 = select(_1957, -90.0f, _1959);
    float _1961 = select(_1958, 90.0f, _1960);
    _1963 = _1961;
  } else {
    _1963 = 0.0f;
  }
  bool _1964 = (_1963 < 0.0f);
  float _1965 = _1963 + 360.0f;
  float _1966 = select(_1964, _1965, _1963);
  bool _1967 = (_1966 < -180.0f);
  if (_1967) {
    float _1969 = _1966 + 360.0f;
    _1975 = _1969;
  } else {
    bool _1971 = (_1966 > 180.0f);
    if (_1971) {
      float _1973 = _1966 + -360.0f;
      _1975 = _1973;
    } else {
      _1975 = _1966;
    }
  }
  bool _1976 = (_1975 > -67.5f);
  bool _1977 = (_1975 < 67.5f);
  bool _1978 = _1976 && _1977;
  if (_1978) {
    float _1980 = _1975 + 67.5f;
    float _1981 = _1980 * 0.029629629105329514f;
    int _1982 = int(_1981);
    float _1983 = float((int)(_1982));
    float _1984 = _1981 - _1983;
    float _1985 = _1984 * _1984;
    float _1986 = _1985 * _1984;
    bool _1987 = (_1982 == 3);
    if (_1987) {
      float _1989 = _1986 * 0.1666666716337204f;
      float _1990 = _1985 * 0.5f;
      float _1991 = _1984 * 0.5f;
      float _1992 = 0.1666666716337204f - _1991;
      float _1993 = _1992 + _1990;
      float _1994 = _1993 - _1989;
      _2014 = _1994;
    } else {
      bool _1996 = (_1982 == 2);
      if (_1996) {
        float _1998 = _1986 * 0.5f;
        float _1999 = 0.6666666865348816f - _1985;
        float _2000 = _1999 + _1998;
        _2014 = _2000;
      } else {
        bool _2002 = (_1982 == 1);
        if (_2002) {
          float _2004 = _1986 * -0.5f;
          float _2005 = _1985 + _1984;
          float _2006 = _2005 * 0.5f;
          float _2007 = _2004 + 0.1666666716337204f;
          float _2008 = _2007 + _2006;
          _2014 = _2008;
        } else {
          bool _2010 = (_1982 == 0);
          float _2011 = _1986 * 0.1666666716337204f;
          float _2012 = select(_2010, _2011, 0.0f);
          _2014 = _2012;
        }
      }
    }
  } else {
    _2014 = 0.0f;
  }
  float _2015 = 0.029999999329447746f - _1932;
  float _2016 = _1890 * 0.27000001072883606f;
  float _2017 = _2016 * _2015;
  float _2018 = _2017 * _2014;
  float _2019 = _2018 + _1932;
  float _2020 = _2019 * 1.4514394998550415f;
  float _2021 = mad(-0.23651081323623657f, _1933, _2020);
  float _2022 = mad(-0.2149285525083542f, _1934, _2021);
  float _2023 = _2019 * -0.07655388116836548f;
  float _2024 = mad(1.1762300729751587f, _1933, _2023);
  float _2025 = mad(-0.09967593848705292f, _1934, _2024);
  float _2026 = _2019 * 0.008316130377352238f;
  float _2027 = mad(-0.006032450124621391f, _1933, _2026);
  float _2028 = mad(0.9977162480354309f, _1934, _2027);
  float _2029 = _2022 * 0.970889151096344f;
  float _2030 = mad(0.026963282376527786f, _2025, _2029);
  float _2031 = mad(0.0021475818939507008f, _2028, _2030);
  float _2032 = _2022 * 0.010889154858887196f;
  float _2033 = mad(0.9869632720947266f, _2025, _2032);
  float _2034 = mad(0.0021475818939507008f, _2028, _2033);
  float _2035 = mad(0.026963282376527786f, _2025, _2032);
  float _2036 = mad(0.9621475338935852f, _2028, _2035);
  bool _2037 = (_2031 <= 0.0f);
  float _2038 = select(_2037, 6.103515625e-05f, _2031);
  float _2039 = log2(_2038);
  float _2040 = _2039 * 0.3010300099849701f;
  bool _2041 = !(_2040 <= -5.2601776123046875f);
  if (_2041) {
    bool _2043 = (_2040 > -5.2601776123046875f);
    bool _2044 = (_2040 < -0.7447274923324585f);
    bool _2045 = _2043 && _2044;
    if (_2045) {
      float _2047 = _2039 * 0.19999998807907104f;
      float _2048 = _2047 + 3.494786262512207f;
      int _2049 = int(_2048);
      float _2050 = float((int)(_2049));
      float _2051 = _2048 - _2050;
      float _2053 = _global_0[_2049];
      int _2054 = _2049 + 1;
      float _2056 = _global_0[_2054];
      int _2057 = _2049 + 2;
      float _2059 = _global_0[_2057];
      float _2060 = _2051 * _2051;
      float _2061 = _2053 * 0.5f;
      float _2062 = mad(_2056, -1.0f, _2061);
      float _2063 = mad(_2059, 0.5f, _2062);
      float _2064 = _2056 - _2053;
      float _2065 = mad(_2056, 0.5f, _2061);
      float _2066 = dot(float3(_2060, _2051, 1.0f), float3(_2063, _2064, _2065));
      _2093 = _2066;
    } else {
      bool _2068 = (_2040 >= -0.7447274923324585f);
      bool _2069 = (_2040 < 4.673812389373779f);
      bool _2070 = _2068 && _2069;
      if (_2070) {
        float _2072 = _2039 * 0.1666666567325592f;
        float _2073 = _2072 + 0.4123218357563019f;
        int _2074 = int(_2073);
        float _2075 = float((int)(_2074));
        float _2076 = _2073 - _2075;
        float _2078 = _global_1[_2074];
        int _2079 = _2074 + 1;
        float _2081 = _global_1[_2079];
        int _2082 = _2074 + 2;
        float _2084 = _global_1[_2082];
        float _2085 = _2076 * _2076;
        float _2086 = _2078 * 0.5f;
        float _2087 = mad(_2081, -1.0f, _2086);
        float _2088 = mad(_2084, 0.5f, _2087);
        float _2089 = _2081 - _2078;
        float _2090 = mad(_2081, 0.5f, _2086);
        float _2091 = dot(float3(_2085, _2076, 1.0f), float3(_2088, _2089, _2090));
        _2093 = _2091;
      } else {
        _2093 = 4.0f;
      }
    }
  } else {
    _2093 = -4.0f;
  }
  float _2094 = _2093 * 3.321928024291992f;
  float _2095 = exp2(_2094);
  bool _2096 = (_2034 <= 0.0f);
  float _2097 = select(_2096, 6.103515625e-05f, _2034);
  float _2098 = log2(_2097);
  float _2099 = _2098 * 0.3010300099849701f;
  bool _2100 = !(_2099 <= -5.2601776123046875f);
  if (_2100) {
    bool _2102 = (_2099 > -5.2601776123046875f);
    bool _2103 = (_2099 < -0.7447274923324585f);
    bool _2104 = _2102 && _2103;
    if (_2104) {
      float _2106 = _2098 * 0.19999998807907104f;
      float _2107 = _2106 + 3.494786262512207f;
      int _2108 = int(_2107);
      float _2109 = float((int)(_2108));
      float _2110 = _2107 - _2109;
      float _2112 = _global_0[_2108];
      int _2113 = _2108 + 1;
      float _2115 = _global_0[_2113];
      int _2116 = _2108 + 2;
      float _2118 = _global_0[_2116];
      float _2119 = _2110 * _2110;
      float _2120 = _2112 * 0.5f;
      float _2121 = mad(_2115, -1.0f, _2120);
      float _2122 = mad(_2118, 0.5f, _2121);
      float _2123 = _2115 - _2112;
      float _2124 = mad(_2115, 0.5f, _2120);
      float _2125 = dot(float3(_2119, _2110, 1.0f), float3(_2122, _2123, _2124));
      _2152 = _2125;
    } else {
      bool _2127 = (_2099 >= -0.7447274923324585f);
      bool _2128 = (_2099 < 4.673812389373779f);
      bool _2129 = _2127 && _2128;
      if (_2129) {
        float _2131 = _2098 * 0.1666666567325592f;
        float _2132 = _2131 + 0.4123218357563019f;
        int _2133 = int(_2132);
        float _2134 = float((int)(_2133));
        float _2135 = _2132 - _2134;
        float _2137 = _global_1[_2133];
        int _2138 = _2133 + 1;
        float _2140 = _global_1[_2138];
        int _2141 = _2133 + 2;
        float _2143 = _global_1[_2141];
        float _2144 = _2135 * _2135;
        float _2145 = _2137 * 0.5f;
        float _2146 = mad(_2140, -1.0f, _2145);
        float _2147 = mad(_2143, 0.5f, _2146);
        float _2148 = _2140 - _2137;
        float _2149 = mad(_2140, 0.5f, _2145);
        float _2150 = dot(float3(_2144, _2135, 1.0f), float3(_2147, _2148, _2149));
        _2152 = _2150;
      } else {
        _2152 = 4.0f;
      }
    }
  } else {
    _2152 = -4.0f;
  }
  float _2153 = _2152 * 3.321928024291992f;
  float _2154 = exp2(_2153);
  bool _2155 = (_2036 <= 0.0f);
  float _2156 = select(_2155, 6.103515625e-05f, _2036);
  float _2157 = log2(_2156);
  float _2158 = _2157 * 0.3010300099849701f;
  bool _2159 = !(_2158 <= -5.2601776123046875f);
  if (_2159) {
    bool _2161 = (_2158 > -5.2601776123046875f);
    bool _2162 = (_2158 < -0.7447274923324585f);
    bool _2163 = _2161 && _2162;
    if (_2163) {
      float _2165 = _2157 * 0.19999998807907104f;
      float _2166 = _2165 + 3.494786262512207f;
      int _2167 = int(_2166);
      float _2168 = float((int)(_2167));
      float _2169 = _2166 - _2168;
      float _2171 = _global_0[_2167];
      int _2172 = _2167 + 1;
      float _2174 = _global_0[_2172];
      int _2175 = _2167 + 2;
      float _2177 = _global_0[_2175];
      float _2178 = _2169 * _2169;
      float _2179 = _2171 * 0.5f;
      float _2180 = mad(_2174, -1.0f, _2179);
      float _2181 = mad(_2177, 0.5f, _2180);
      float _2182 = _2174 - _2171;
      float _2183 = mad(_2174, 0.5f, _2179);
      float _2184 = dot(float3(_2178, _2169, 1.0f), float3(_2181, _2182, _2183));
      _2211 = _2184;
    } else {
      bool _2186 = (_2158 >= -0.7447274923324585f);
      bool _2187 = (_2158 < 4.673812389373779f);
      bool _2188 = _2186 && _2187;
      if (_2188) {
        float _2190 = _2157 * 0.1666666567325592f;
        float _2191 = _2190 + 0.4123218357563019f;
        int _2192 = int(_2191);
        float _2193 = float((int)(_2192));
        float _2194 = _2191 - _2193;
        float _2196 = _global_1[_2192];
        int _2197 = _2192 + 1;
        float _2199 = _global_1[_2197];
        int _2200 = _2192 + 2;
        float _2202 = _global_1[_2200];
        float _2203 = _2194 * _2194;
        float _2204 = _2196 * 0.5f;
        float _2205 = mad(_2199, -1.0f, _2204);
        float _2206 = mad(_2202, 0.5f, _2205);
        float _2207 = _2199 - _2196;
        float _2208 = mad(_2199, 0.5f, _2204);
        float _2209 = dot(float3(_2203, _2194, 1.0f), float3(_2206, _2207, _2208));
        _2211 = _2209;
      } else {
        _2211 = 4.0f;
      }
    }
  } else {
    _2211 = -4.0f;
  }
  float _2212 = _2211 * 3.321928024291992f;
  float _2213 = exp2(_2212);
  float _2214 = _2095 * 0.6954521536827087f;
  float _2215 = mad(0.14067868888378143f, _2154, _2214);
  float _2216 = mad(0.16386905312538147f, _2213, _2215);
  float _2217 = _2095 * 0.044794611632823944f;
  float _2218 = mad(0.8596709370613098f, _2154, _2217);
  float _2219 = mad(0.0955343171954155f, _2213, _2218);
  float _2220 = _2095 * -0.005525869783014059f;
  float _2221 = mad(0.004025210160762072f, _2154, _2220);
  float _2222 = mad(1.0015007257461548f, _2213, _2221);
  float _2223 = _2216 * 1.4514394998550415f;
  float _2224 = mad(-0.23651081323623657f, _2219, _2223);
  float _2225 = mad(-0.2149285525083542f, _2222, _2224);
  float _2226 = _2216 * -0.07655388116836548f;
  float _2227 = mad(1.1762300729751587f, _2219, _2226);
  float _2228 = mad(-0.09967593848705292f, _2222, _2227);
  float _2229 = _2216 * 0.008316130377352238f;
  float _2230 = mad(-0.006032450124621391f, _2219, _2229);
  float _2231 = mad(0.9977162480354309f, _2222, _2230);
  bool _2234 = !(cb6_028w == 0.0f);
  bool _2235 = (_2225 <= 0.0f);
  float _2236 = select(_2235, 9.999999747378752e-05f, _2225);
  float _2237 = log2(_2236);
  float _2238 = _2237 * 0.3010300099849701f;
  float _2241 = log2(cb6_018x);
  float _2242 = _2241 * 0.3010300099849701f;
  bool _2243 = !(_2238 <= _2242);
  if (_2234) {
    if (!_2243) {
      float _2248 = cb6_019z * _2238;
      float _2250 = log2(cb6_018y);
      float _2251 = _2250 * 0.3010300099849701f;
      float _2252 = cb6_019z * 0.3010300099849701f;
      float _2253 = _2252 * _2241;
      float _2254 = _2251 + _2248;
      float _2255 = _2254 - _2253;
      _2332 = _2255;
    } else {
      bool _2257 = (_2238 > _2242);
      float _2259 = log2(cb6_018z);
      float _2260 = _2259 * 0.3010300099849701f;
      bool _2261 = (_2238 < _2260);
      bool _2262 = _2257 && _2261;
      if (_2262) {
        float _2264 = _2237 - _2241;
        float _2265 = _2264 * 2.107210159301758f;
        float _2266 = _2259 - _2241;
        float _2267 = _2266 * 0.3010300099849701f;
        float _2268 = _2265 / _2267;
        int _2269 = int(_2268);
        float _2270 = float((int)(_2269));
        float _2271 = _2268 - _2270;
        // uint _2272 = _2269 + 8u;
        // uint _2275 = _2269 + 9u;
        // uint _2278 = _2269 + 10u;
        float _2281 = _2271 * _2271;
        // float _2282 = cb6_008x * 0.5f;
        float _2282 = cb6_008[_2269].x * 0.5f;
        // float _2283 = mad(cb6_009x, -1.0f, _2282);
        float _2283 = mad(cb6_008[_2269 + 1].x, -1.0f, _2282);
        // float _2284 = mad(cb6_010x, 0.5f, _2283);
        float _2284 = mad(cb6_008[_2269 + 2].x, 0.5f, _2283);
        // float _2285 = cb6_009x - cb6_008x;
        float _2285 = cb6_008[_2269 + 1].x - cb6_008[_2269].x;
        // float _2286 = mad(cb6_009x, 0.5f, _2282);
        float _2286 = mad(cb6_008[_2269 + 1].x, 0.5f, _2282);
        float _2287 = dot(float3(_2281, _2271, 1.0f), float3(_2284, _2285, _2286));
        _2332 = _2287;
      } else {
        bool _2289 = (_2238 >= _2260);
        float _2292 = log2(cb6_019x);
        float _2293 = _2292 * 0.3010300099849701f;
        bool _2294 = (_2238 < _2293);
        bool _2295 = _2289 && _2294;
        if (_2295) {
          float _2297 = _2237 - _2259;
          float _2298 = _2297 * 2.107210159301758f;
          float _2299 = _2292 - _2259;
          float _2300 = _2299 * 0.3010300099849701f;
          float _2301 = _2298 / _2300;
          int _2302 = int(_2301);
          float _2303 = float((int)(_2302));
          float _2304 = _2301 - _2303;
          // uint _2305 = _2302 + 8u;
          // uint _2308 = _2302 + 9u;
          // uint _2311 = _2302 + 10u;
          float _2314 = _2304 * _2304;
          // float _2315 = cb6_008y * 0.5f;
          float _2315 = cb6_008[_2302].y * 0.5f;
          // float _2316 = mad(cb6_009y, -1.0f, _2315);
          float _2316 = mad(cb6_008[_2302 + 1].y, -1.0f, _2315);
          // float _2317 = mad(cb6_010y, 0.5f, _2316);
          float _2317 = mad(cb6_008[_2302 + 2].y, 0.5f, _2316);
          // float _2318 = cb6_009y - cb6_008y;
          float _2318 = cb6_008[_2302 + 1].y - cb6_008[_2302].y;
          // float _2319 = mad(cb6_009y, 0.5f, _2315);
          float _2319 = mad(cb6_008[_2302 + 1].y, 0.5f, _2315);
          float _2320 = dot(float3(_2314, _2304, 1.0f), float3(_2317, _2318, _2319));
          _2332 = _2320;
        } else {
          float _2323 = cb6_019w * _2238;
          float _2325 = log2(cb6_019y);
          float _2326 = _2325 * 0.3010300099849701f;
          float _2327 = cb6_019w * 0.3010300099849701f;
          float _2328 = _2327 * _2292;
          float _2329 = _2326 + _2323;
          float _2330 = _2329 - _2328;
          _2332 = _2330;
        }
      }
    }
    float _2333 = _2332 * 3.321928024291992f;
    float _2334 = exp2(_2333);
    bool _2335 = (_2228 <= 0.0f);
    float _2336 = select(_2335, 9.999999747378752e-05f, _2228);
    float _2337 = log2(_2336);
    float _2338 = _2337 * 0.3010300099849701f;
    bool _2339 = !(_2338 <= _2242);
    if (!_2339) {
      float _2343 = cb6_019z * _2338;
      float _2345 = log2(cb6_018y);
      float _2346 = _2345 * 0.3010300099849701f;
      float _2347 = cb6_019z * 0.3010300099849701f;
      float _2348 = _2347 * _2241;
      float _2349 = _2346 + _2343;
      float _2350 = _2349 - _2348;
      _2427 = _2350;
    } else {
      bool _2352 = (_2338 > _2242);
      float _2354 = log2(cb6_018z);
      float _2355 = _2354 * 0.3010300099849701f;
      bool _2356 = (_2338 < _2355);
      bool _2357 = _2352 && _2356;
      if (_2357) {
        float _2359 = _2337 - _2241;
        float _2360 = _2359 * 2.107210159301758f;
        float _2361 = _2354 - _2241;
        float _2362 = _2361 * 0.3010300099849701f;
        float _2363 = _2360 / _2362;
        int _2364 = int(_2363);
        float _2365 = float((int)(_2364));
        float _2366 = _2363 - _2365;
        // uint _2367 = _2364 + 8u;
        // uint _2370 = _2364 + 9u;
        // uint _2373 = _2364 + 10u;
        float _2376 = _2366 * _2366;
        // float _2377 = cb6_008x * 0.5f;
        float _2377 = cb6_008[_2364].x * 0.5f;
        // float _2378 = mad(cb6_009x, -1.0f, _2377);
        float _2378 = mad(cb6_008[_2364 + 1].x, -1.0f, _2377);
        // float _2379 = mad(cb6_010x, 0.5f, _2378);
        float _2379 = mad(cb6_008[_2364 + 2].x, 0.5f, _2378);
        // float _2380 = cb6_009x - cb6_008x;
        float _2380 = cb6_008[_2364 + 1].x - cb6_008[_2364].x;
        // float _2381 = mad(cb6_009x, 0.5f, _2377);
        float _2381 = mad(cb6_008[_2364 + 1].x, 0.5f, _2377);
        float _2382 = dot(float3(_2376, _2366, 1.0f), float3(_2379, _2380, _2381));
        _2427 = _2382;
      } else {
        bool _2384 = (_2338 >= _2355);
        float _2387 = log2(cb6_019x);
        float _2388 = _2387 * 0.3010300099849701f;
        bool _2389 = (_2338 < _2388);
        bool _2390 = _2384 && _2389;
        if (_2390) {
          float _2392 = _2337 - _2354;
          float _2393 = _2392 * 2.107210159301758f;
          float _2394 = _2387 - _2354;
          float _2395 = _2394 * 0.3010300099849701f;
          float _2396 = _2393 / _2395;
          int _2397 = int(_2396);
          float _2398 = float((int)(_2397));
          float _2399 = _2396 - _2398;
          // uint _2400 = _2397 + 8u;
          // uint _2403 = _2397 + 9u;
          // uint _2406 = _2397 + 10u;
          float _2409 = _2399 * _2399;
          // float _2410 = cb6_008y * 0.5f;
          float _2410 = cb6_008[_2397].y * 0.5f;
          // float _2411 = mad(cb6_009y, -1.0f, _2410);
          float _2411 = mad(cb6_008[_2397 + 1].y, -1.0f, _2410);
          // float _2412 = mad(cb6_010y, 0.5f, _2411);
          float _2412 = mad(cb6_008[_2397 + 2].y, 0.5f, _2411);
          // float _2413 = cb6_009y - cb6_008y;
          float _2413 = cb6_008[_2397 + 1].y - cb6_008[_2397].y;
          // float _2414 = mad(cb6_009y, 0.5f, _2410);
          float _2414 = mad(cb6_008[_2397 + 1].y, 0.5f, _2410);
          float _2415 = dot(float3(_2409, _2399, 1.0f), float3(_2412, _2413, _2414));
          _2427 = _2415;
        } else {
          float _2418 = cb6_019w * _2338;
          float _2420 = log2(cb6_019y);
          float _2421 = _2420 * 0.3010300099849701f;
          float _2422 = cb6_019w * 0.3010300099849701f;
          float _2423 = _2422 * _2387;
          float _2424 = _2421 + _2418;
          float _2425 = _2424 - _2423;
          _2427 = _2425;
        }
      }
    }
    float _2428 = _2427 * 3.321928024291992f;
    float _2429 = exp2(_2428);
    bool _2430 = (_2231 <= 0.0f);
    float _2431 = select(_2430, 9.999999747378752e-05f, _2231);
    float _2432 = log2(_2431);
    float _2433 = _2432 * 0.3010300099849701f;
    bool _2434 = !(_2433 <= _2242);
    if (!_2434) {
      float _2438 = cb6_019z * _2433;
      float _2440 = log2(cb6_018y);
      float _2441 = _2440 * 0.3010300099849701f;
      float _2442 = cb6_019z * 0.3010300099849701f;
      float _2443 = _2442 * _2241;
      float _2444 = _2441 + _2438;
      float _2445 = _2444 - _2443;
      _2799 = _2445;
      _2800 = _2334;
      _2801 = _2429;
    } else {
      bool _2447 = (_2433 > _2242);
      float _2449 = log2(cb6_018z);
      float _2450 = _2449 * 0.3010300099849701f;
      bool _2451 = (_2433 < _2450);
      bool _2452 = _2447 && _2451;
      if (_2452) {
        float _2454 = _2432 - _2241;
        float _2455 = _2454 * 2.107210159301758f;
        float _2456 = _2449 - _2241;
        float _2457 = _2456 * 0.3010300099849701f;
        float _2458 = _2455 / _2457;
        int _2459 = int(_2458);
        float _2460 = float((int)(_2459));
        float _2461 = _2458 - _2460;
        // uint _2462 = _2459 + 8u;
        // uint _2465 = _2459 + 9u;
        // uint _2468 = _2459 + 10u;
        float _2471 = _2461 * _2461;
        // float _2472 = cb6_008x * 0.5f;
        float _2472 = cb6_008[_2459].x * 0.5f;
        // float _2473 = mad(cb6_009x, -1.0f, _2472);
        float _2473 = mad(cb6_008[_2459 + 1].x, -1.0f, _2472);
        // float _2474 = mad(cb6_010x, 0.5f, _2473);
        float _2474 = mad(cb6_008[_2459 + 2].x, 0.5f, _2473);
        // float _2475 = cb6_009x - cb6_008x;
        float _2475 = cb6_008[_2459 + 1].x - cb6_008[_2459].x;
        // float _2476 = mad(cb6_009x, 0.5f, _2472);
        float _2476 = mad(cb6_008[_2459 + 1].x, 0.5f, _2472);
        float _2477 = dot(float3(_2471, _2461, 1.0f), float3(_2474, _2475, _2476));
        _2799 = _2477;
        _2800 = _2334;
        _2801 = _2429;
      } else {
        bool _2479 = (_2433 >= _2450);
        float _2482 = log2(cb6_019x);
        float _2483 = _2482 * 0.3010300099849701f;
        bool _2484 = (_2433 < _2483);
        bool _2485 = _2479 && _2484;
        if (_2485) {
          float _2487 = _2432 - _2449;
          float _2488 = _2487 * 2.107210159301758f;
          float _2489 = _2482 - _2449;
          float _2490 = _2489 * 0.3010300099849701f;
          float _2491 = _2488 / _2490;
          int _2492 = int(_2491);
          float _2493 = float((int)(_2492));
          float _2494 = _2491 - _2493;
          // uint _2495 = _2492 + 8u;
          // uint _2498 = _2492 + 9u;
          // uint _2501 = _2492 + 10u;
          float _2504 = _2494 * _2494;
          // float _2505 = cb6_008y * 0.5f;
          float _2505 = cb6_008[_2492].y * 0.5f;
          // float _2506 = mad(cb6_009y, -1.0f, _2505);
          float _2506 = mad(cb6_008[_2492 + 1].y, -1.0f, _2505);
          // float _2507 = mad(cb6_010y, 0.5f, _2506);
          float _2507 = mad(cb6_008[_2492 + 2].y, 0.5f, _2506);
          // float _2508 = cb6_009y - cb6_008y;
          float _2508 = cb6_008[_2492 + 1].y - cb6_008[_2492].y;
          // float _2509 = mad(cb6_009y, 0.5f, _2505);
          float _2509 = mad(cb6_008[_2492 + 1].y, 0.5f, _2505);
          float _2510 = dot(float3(_2504, _2494, 1.0f), float3(_2507, _2508, _2509));
          _2799 = _2510;
          _2800 = _2334;
          _2801 = _2429;
        } else {
          float _2513 = cb6_019w * _2433;
          float _2515 = log2(cb6_019y);
          float _2516 = _2515 * 0.3010300099849701f;
          float _2517 = cb6_019w * 0.3010300099849701f;
          float _2518 = _2517 * _2482;
          float _2519 = _2516 + _2513;
          float _2520 = _2519 - _2518;
          _2799 = _2520;
          _2800 = _2334;
          _2801 = _2429;
        }
      }
    }
  } else {
    if (!_2243) {
      float _2525 = cb6_019z * _2238;
      float _2527 = log2(cb6_018y);
      float _2528 = _2527 * 0.3010300099849701f;
      float _2529 = cb6_019z * 0.3010300099849701f;
      float _2530 = _2529 * _2241;
      float _2531 = _2528 + _2525;
      float _2532 = _2531 - _2530;
      _2609 = _2532;
    } else {
      bool _2534 = (_2238 > _2242);
      float _2536 = log2(cb6_018z);
      float _2537 = _2536 * 0.3010300099849701f;
      bool _2538 = (_2238 < _2537);
      bool _2539 = _2534 && _2538;
      if (_2539) {
        float _2541 = _2237 - _2241;
        float _2542 = _2541 * 2.107210159301758f;
        float _2543 = _2536 - _2241;
        float _2544 = _2543 * 0.3010300099849701f;
        float _2545 = _2542 / _2544;
        int _2546 = int(_2545);
        float _2547 = float((int)(_2546));
        float _2548 = _2545 - _2547;
        // uint _2549 = _2546 + 8u;
        // uint _2552 = _2546 + 9u;
        // uint _2555 = _2546 + 10u;
        float _2558 = _2548 * _2548;
        // float _2559 = cb6_008x * 0.5f;
        float _2559 = cb6_008[_2546].x * 0.5f;
        // float _2560 = mad(cb6_009x, -1.0f, _2559);
        float _2560 = mad(cb6_008[_2546 + 1].x, -1.0f, _2559);
        // float _2561 = mad(cb6_010x, 0.5f, _2560);
        float _2561 = mad(cb6_008[_2546 + 2].x, 0.5f, _2560);
        // float _2562 = cb6_009x - cb6_008x;
        float _2562 = cb6_008[_2546 + 1].x - cb6_008[_2546].x;
        // float _2563 = mad(cb6_009x, 0.5f, _2559);
        float _2563 = mad(cb6_008[_2546 + 1].x, 0.5f, _2559);
        float _2564 = dot(float3(_2558, _2548, 1.0f), float3(_2561, _2562, _2563));
        _2609 = _2564;
      } else {
        bool _2566 = (_2238 >= _2537);
        float _2569 = log2(cb6_019x);
        float _2570 = _2569 * 0.3010300099849701f;
        bool _2571 = (_2238 < _2570);
        bool _2572 = _2566 && _2571;
        if (_2572) {
          float _2574 = _2237 - _2536;
          float _2575 = _2574 * 2.107210159301758f;
          float _2576 = _2569 - _2536;
          float _2577 = _2576 * 0.3010300099849701f;
          float _2578 = _2575 / _2577;
          int _2579 = int(_2578);
          float _2580 = float((int)(_2579));
          float _2581 = _2578 - _2580;
          // uint _2582 = _2579 + 8u;
          // uint _2585 = _2579 + 9u;
          // uint _2588 = _2579 + 10u;
          float _2591 = _2581 * _2581;
          // float _2592 = cb6_008y * 0.5f;
          float _2592 = cb6_008[_2579].y * 0.5f;
          // float _2593 = mad(cb6_009y, -1.0f, _2592);
          float _2593 = mad(cb6_008[_2579 + 1].y, -1.0f, _2592);
          // float _2594 = mad(cb6_010y, 0.5f, _2593);
          float _2594 = mad(cb6_008[_2579 + 2].y, 0.5f, _2593);
          // float _2595 = cb6_009y - cb6_008y;
          float _2595 = cb6_008[_2579 + 1].y - cb6_008[_2579].y;
          // float _2596 = mad(cb6_009y, 0.5f, _2592);
          float _2596 = mad(cb6_008[_2579 + 1].y, 0.5f, _2592);
          float _2597 = dot(float3(_2591, _2581, 1.0f), float3(_2594, _2595, _2596));
          _2609 = _2597;
        } else {
          float _2600 = cb6_019w * _2238;
          float _2602 = log2(cb6_019y);
          float _2603 = _2602 * 0.3010300099849701f;
          float _2604 = cb6_019w * 0.3010300099849701f;
          float _2605 = _2604 * _2569;
          float _2606 = _2603 + _2600;
          float _2607 = _2606 - _2605;
          _2609 = _2607;
        }
      }
    }
    float _2610 = _2609 * 3.321928024291992f;
    float _2611 = exp2(_2610);
    bool _2612 = (_2228 <= 0.0f);
    float _2613 = select(_2612, 9.999999747378752e-05f, _2228);
    float _2614 = log2(_2613);
    float _2615 = _2614 * 0.3010300099849701f;
    bool _2616 = !(_2615 <= _2242);
    if (!_2616) {
      float _2620 = cb6_019z * _2615;
      float _2622 = log2(cb6_018y);
      float _2623 = _2622 * 0.3010300099849701f;
      float _2624 = cb6_019z * 0.3010300099849701f;
      float _2625 = _2624 * _2241;
      float _2626 = _2623 + _2620;
      float _2627 = _2626 - _2625;
      _2704 = _2627;
    } else {
      bool _2629 = (_2615 > _2242);
      float _2631 = log2(cb6_018z);
      float _2632 = _2631 * 0.3010300099849701f;
      bool _2633 = (_2615 < _2632);
      bool _2634 = _2629 && _2633;
      if (_2634) {
        float _2636 = _2614 - _2241;
        float _2637 = _2636 * 2.107210159301758f;
        float _2638 = _2631 - _2241;
        float _2639 = _2638 * 0.3010300099849701f;
        float _2640 = _2637 / _2639;
        int _2641 = int(_2640);
        float _2642 = float((int)(_2641));
        float _2643 = _2640 - _2642;
        // uint _2644 = _2641 + 8u;
        // uint _2647 = _2641 + 9u;
        // uint _2650 = _2641 + 10u;
        float _2653 = _2643 * _2643;
        // float _2654 = cb6_008x * 0.5f;
        float _2654 = cb6_008[_2641].x * 0.5f;
        // float _2655 = mad(cb6_009x, -1.0f, _2654);
        float _2655 = mad(cb6_008[_2641 + 1].x, -1.0f, _2654);
        // float _2656 = mad(cb6_010x, 0.5f, _2655);
        float _2656 = mad(cb6_008[_2641 + 2].x, 0.5f, _2655);
        // float _2657 = cb6_009x - cb6_008x;
        float _2657 = cb6_008[_2641 + 1].x - cb6_008[_2641].x;
        // float _2658 = mad(cb6_009x, 0.5f, _2654);
        float _2658 = mad(cb6_008[_2641 + 1].x, 0.5f, _2654);
        float _2659 = dot(float3(_2653, _2643, 1.0f), float3(_2656, _2657, _2658));
        _2704 = _2659;
      } else {
        bool _2661 = (_2615 >= _2632);
        float _2664 = log2(cb6_019x);
        float _2665 = _2664 * 0.3010300099849701f;
        bool _2666 = (_2615 < _2665);
        bool _2667 = _2661 && _2666;
        if (_2667) {
          float _2669 = _2614 - _2631;
          float _2670 = _2669 * 2.107210159301758f;
          float _2671 = _2664 - _2631;
          float _2672 = _2671 * 0.3010300099849701f;
          float _2673 = _2670 / _2672;
          int _2674 = int(_2673);
          float _2675 = float((int)(_2674));
          float _2676 = _2673 - _2675;
          // uint _2677 = _2674 + 8u;
          // uint _2680 = _2674 + 9u;
          // uint _2683 = _2674 + 10u;
          float _2686 = _2676 * _2676;
          // float _2687 = cb6_008y * 0.5f;
          float _2687 = cb6_008[_2674].y * 0.5f;
          // float _2688 = mad(cb6_009y, -1.0f, _2687);
          float _2688 = mad(cb6_008[_2674 + 1].y, -1.0f, _2687);
          // float _2689 = mad(cb6_010y, 0.5f, _2688);
          float _2689 = mad(cb6_008[_2674 + 2].y, 0.5f, _2688);
          // float _2690 = cb6_009y - cb6_008y;
          float _2690 = cb6_008[_2674 + 1].y - cb6_008[_2674].y;
          // float _2691 = mad(cb6_009y, 0.5f, _2687);
          float _2691 = mad(cb6_008[_2674 + 1].y, 0.5f, _2687);
          float _2692 = dot(float3(_2686, _2676, 1.0f), float3(_2689, _2690, _2691));
          _2704 = _2692;
        } else {
          float _2695 = cb6_019w * _2615;
          float _2697 = log2(cb6_019y);
          float _2698 = _2697 * 0.3010300099849701f;
          float _2699 = cb6_019w * 0.3010300099849701f;
          float _2700 = _2699 * _2664;
          float _2701 = _2698 + _2695;
          float _2702 = _2701 - _2700;
          _2704 = _2702;
        }
      }
    }
    float _2705 = _2704 * 3.321928024291992f;
    float _2706 = exp2(_2705);
    bool _2707 = (_2231 <= 0.0f);
    float _2708 = select(_2707, 9.999999747378752e-05f, _2231);
    float _2709 = log2(_2708);
    float _2710 = _2709 * 0.3010300099849701f;
    bool _2711 = !(_2710 <= _2242);
    if (!_2711) {
      float _2715 = cb6_019z * _2710;
      float _2717 = log2(cb6_018y);
      float _2718 = _2717 * 0.3010300099849701f;
      float _2719 = cb6_019z * 0.3010300099849701f;
      float _2720 = _2719 * _2241;
      float _2721 = _2718 + _2715;
      float _2722 = _2721 - _2720;
      _2799 = _2722;
      _2800 = _2611;
      _2801 = _2706;
    } else {
      bool _2724 = (_2710 > _2242);
      float _2726 = log2(cb6_018z);
      float _2727 = _2726 * 0.3010300099849701f;
      bool _2728 = (_2710 < _2727);
      bool _2729 = _2724 && _2728;
      if (_2729) {
        float _2731 = _2709 - _2241;
        float _2732 = _2731 * 2.107210159301758f;
        float _2733 = _2726 - _2241;
        float _2734 = _2733 * 0.3010300099849701f;
        float _2735 = _2732 / _2734;
        int _2736 = int(_2735);
        float _2737 = float((int)(_2736));
        float _2738 = _2735 - _2737;
        // uint _2739 = _2736 + 8u;
        // uint _2742 = _2736 + 9u;
        // uint _2745 = _2736 + 10u;
        float _2748 = _2738 * _2738;
        // float _2749 = cb6_008x * 0.5f;
        float _2749 = cb6_008[_2736].x * 0.5f;
        // float _2750 = mad(cb6_009x, -1.0f, _2749);
        float _2750 = mad(cb6_008[_2736 + 1].x, -1.0f, _2749);
        // float _2751 = mad(cb6_010x, 0.5f, _2750);
        float _2751 = mad(cb6_008[_2736 + 2].x, 0.5f, _2750);
        // float _2752 = cb6_009x - cb6_008x;
        float _2752 = cb6_008[_2736 + 1].x - cb6_008[_2736].x;
        // float _2753 = mad(cb6_009x, 0.5f, _2749);
        float _2753 = mad(cb6_008[_2736 + 1].x, 0.5f, _2749);
        float _2754 = dot(float3(_2748, _2738, 1.0f), float3(_2751, _2752, _2753));
        _2799 = _2754;
        _2800 = _2611;
        _2801 = _2706;
      } else {
        bool _2756 = (_2710 >= _2727);
        float _2759 = log2(cb6_019x);
        float _2760 = _2759 * 0.3010300099849701f;
        bool _2761 = (_2710 < _2760);
        bool _2762 = _2756 && _2761;
        if (_2762) {
          float _2764 = _2709 - _2726;
          float _2765 = _2764 * 2.107210159301758f;
          float _2766 = _2759 - _2726;
          float _2767 = _2766 * 0.3010300099849701f;
          float _2768 = _2765 / _2767;
          int _2769 = int(_2768);
          float _2770 = float((int)(_2769));
          float _2771 = _2768 - _2770;
          // uint _2772 = _2769 + 8u;
          // uint _2775 = _2769 + 9u;
          // uint _2778 = _2769 + 10u;
          float _2781 = _2771 * _2771;
          // float _2782 = cb6_008y * 0.5f;
          float _2782 = cb6_008[_2769].y * 0.5f;
          // float _2783 = mad(cb6_009y, -1.0f, _2782);
          float _2783 = mad(cb6_008[_2769 + 1].y, -1.0f, _2782);
          // float _2784 = mad(cb6_010y, 0.5f, _2783);
          float _2784 = mad(cb6_008[_2769 + 2].y, 0.5f, _2783);
          // float _2785 = cb6_009y - cb6_008y;
          float _2785 = cb6_008[_2769 + 1].y - cb6_008[_2769].y;
          // float _2786 = mad(cb6_009y, 0.5f, _2782);
          float _2786 = mad(cb6_008[_2769 + 1].y, 0.5f, _2782);
          float _2787 = dot(float3(_2781, _2771, 1.0f), float3(_2784, _2785, _2786));
          _2799 = _2787;
          _2800 = _2611;
          _2801 = _2706;
        } else {
          float _2790 = cb6_019w * _2710;
          float _2792 = log2(cb6_019y);
          float _2793 = _2792 * 0.3010300099849701f;
          float _2794 = cb6_019w * 0.3010300099849701f;
          float _2795 = _2794 * _2759;
          float _2796 = _2793 + _2790;
          float _2797 = _2796 - _2795;
          _2799 = _2797;
          _2800 = _2611;
          _2801 = _2706;
        }
      }
    }
  }
  float _2802 = _2799 * 3.321928024291992f;
  float _2803 = exp2(_2802);
  float _2807 = _2800 - cb6_027x;
  float _2808 = cb6_027y - cb6_027x;
  float _2809 = _2807 / _2808;
  float _2810 = _2801 - cb6_027x;
  float _2811 = _2810 / _2808;
  float _2812 = _2803 - cb6_027x;
  float _2813 = _2812 / _2808;
  bool _2815 = !(cb6_028y == 0.0f);
  if (_2815) {
    float _2818 = _2809 * 0.6624541282653809f;
    float _2819 = mad(0.13400420546531677f, _2811, _2818);
    float _2820 = mad(0.15618768334388733f, _2813, _2819);
    float _2821 = _2809 * 0.2722287178039551f;
    float _2822 = mad(0.6740816831588745f, _2811, _2821);
    float _2823 = mad(0.05368952080607414f, _2813, _2822);
    float _2824 = _2809 * -0.005574659910053015f;
    float _2825 = mad(0.004060729872435331f, _2811, _2824);
    float _2826 = mad(1.0103390216827393f, _2813, _2825);
    float _2827 = _2823 + _2820;
    float _2828 = _2827 + _2826;
    bool _2829 = (_2828 == 0.0f);
    float _2830 = select(_2829, 1.000000013351432e-10f, _2828);
    float _2831 = _2820 / _2830;
    float _2832 = _2823 / _2830;
    float _2833 = max(_2823, 0.0f);
    float _2834 = log2(_2833);
    float _2835 = _2834 * cb6_027w;
    float _2836 = exp2(_2835);
    float _2837 = _2836 * _2831;
    float _2838 = max(_2832, 1.000000013351432e-10f);
    float _2839 = _2837 / _2838;
    float _2840 = 1.0f - _2831;
    float _2841 = _2840 - _2832;
    float _2842 = _2836 * _2841;
    float _2843 = _2842 / _2838;
    float _2844 = _2839 * 1.6410235166549683f;
    float _2845 = mad(-0.32480335235595703f, _2836, _2844);
    float _2846 = mad(-0.23642471432685852f, _2843, _2845);
    float _2847 = _2839 * -0.6636630892753601f;
    float _2848 = mad(1.6153318881988525f, _2836, _2847);
    float _2849 = mad(0.016756350174546242f, _2843, _2848);
    float _2850 = _2839 * 0.01172190997749567f;
    float _2851 = mad(-0.008284440264105797f, _2836, _2850);
    float _2852 = mad(0.9883949160575867f, _2843, _2851);
    _2854 = _2846;
    _2855 = _2849;
    _2856 = _2852;
  } else {
    _2854 = _2809;
    _2855 = _2811;
    _2856 = _2813;
  }
  bool _2858 = !(cb6_028x == 0.0f);
  if (_2858) {
    float _2860 = _2854 * 0.9490560293197632f;
    float _2861 = mad(0.047185711562633514f, _2855, _2860);
    float _2862 = mad(0.0037582661025226116f, _2856, _2861);
    float _2863 = _2854 * 0.019056009128689766f;
    float _2864 = mad(0.9771857261657715f, _2855, _2863);
    float _2865 = mad(0.0037582661025226116f, _2856, _2864);
    float _2866 = mad(0.047185711562633514f, _2855, _2863);
    float _2867 = mad(0.9337582588195801f, _2856, _2866);
    _2869 = _2862;
    _2870 = _2865;
    _2871 = _2867;
  } else {
    _2869 = _2854;
    _2870 = _2855;
    _2871 = _2856;
  }
  float _2872 = _2869 * 0.6624541282653809f;
  float _2873 = mad(0.13400420546531677f, _2870, _2872);
  float _2874 = mad(0.15618768334388733f, _2871, _2873);
  float _2875 = _2869 * 0.2722287178039551f;
  float _2876 = mad(0.6740816831588745f, _2870, _2875);
  float _2877 = mad(0.05368952080607414f, _2871, _2876);
  float _2878 = _2869 * -0.005574659910053015f;
  float _2879 = mad(0.004060729872435331f, _2870, _2878);
  float _2880 = mad(1.0103390216827393f, _2871, _2879);
  bool _2882 = !(cb6_028z == 0.0f);
  if (_2882) {
    float _2884 = _2874 * 0.9872239828109741f;
    float _2885 = mad(-0.006113269831985235f, _2877, _2884);
    float _2886 = mad(0.015953300520777702f, _2880, _2885);
    float _2887 = _2874 * -0.007598360069096088f;
    float _2888 = mad(1.0018600225448608f, _2877, _2887);
    float _2889 = mad(0.005330020096153021f, _2880, _2888);
    float _2890 = _2874 * 0.003072570078074932f;
    float _2891 = mad(-0.005095949862152338f, _2877, _2890);
    float _2892 = mad(1.0816800594329834f, _2880, _2891);
    _2894 = _2886;
    _2895 = _2889;
    _2896 = _2892;
  } else {
    _2894 = _2874;
    _2895 = _2877;
    _2896 = _2880;
  }
  float _2909 = cb6_021x * _2894;
  float _2910 = mad(cb6_021y, _2895, _2909);
  float _2911 = mad(cb6_021z, _2896, _2910);
  float _2912 = cb6_022x * _2894;
  float _2913 = mad(cb6_022y, _2895, _2912);
  float _2914 = mad(cb6_022z, _2896, _2913);
  float _2915 = cb6_023x * _2894;
  float _2916 = mad(cb6_023y, _2895, _2915);
  float _2917 = mad(cb6_023z, _2896, _2916);
  bool _2919 = (cb6_027z == 0.0f);
  if (_2919) {
    float _2921 = max(_2911, 0.0f);
    float _2922 = max(_2914, 0.0f);
    float _2923 = max(_2917, 0.0f);
    float _2924 = min(_2921, 1.0f);
    float _2925 = min(_2922, 1.0f);
    float _2926 = min(_2923, 1.0f);
    _3156 = _2924;
    _3157 = _2925;
    _3158 = _2926;
  } else {
    bool _2928 = (cb6_027z == 1.0f);
    if (_2928) {
      float _2930 = saturate(_2911);
      float _2931 = saturate(_2914);
      float _2932 = saturate(_2917);
      _3156 = _2930;
      _3157 = _2931;
      _3158 = _2932;
    } else {
      bool _2934 = (cb6_027z == 2.0f);
      if (_2934) {
        float _2936 = _2808 * _2911;
        float _2937 = _2936 + cb6_027x;
        float _2938 = _2808 * _2914;
        float _2939 = _2938 + cb6_027x;
        float _2940 = _2808 * _2917;
        float _2941 = _2940 + cb6_027x;
        float _2942 = max(_2937, 0.0f);
        float _2943 = max(_2939, 0.0f);
        float _2944 = max(_2941, 0.0f);
        float _2957 = cb6_024x * _2942;
        float _2958 = mad(cb6_024y, _2943, _2957);
        float _2959 = mad(cb6_024z, _2944, _2958);
        float _2960 = cb6_025x * _2942;
        float _2961 = mad(cb6_025y, _2943, _2960);
        float _2962 = mad(cb6_025z, _2944, _2961);
        float _2963 = cb6_026x * _2942;
        float _2964 = mad(cb6_026y, _2943, _2963);
        float _2965 = mad(cb6_026z, _2944, _2964);
        float _2966 = _2959 * 3.24096941947937f;
        float _2967 = mad(-1.537382960319519f, _2962, _2966);
        float _2968 = mad(-0.4986107647418976f, _2965, _2967);
        float _2969 = _2959 * -0.9692438840866089f;
        float _2970 = mad(1.8759678602218628f, _2962, _2969);
        float _2971 = mad(0.041555099189281464f, _2965, _2970);
        float _2972 = _2959 * 0.055630020797252655f;
        float _2973 = mad(-0.2039768397808075f, _2962, _2972);
        float _2974 = mad(1.0569713115692139f, _2965, _2973);
        float _2975 = min(80.0f, cb6_027y);
        float _2976 = 1.0f / _2975;
        float _2977 = _2976 * _2968;
        float _2978 = _2976 * _2971;
        float _2979 = _2976 * _2974;
        _3156 = _2977;
        _3157 = _2978;
        _3158 = _2979;
      } else {
        bool _2981 = (cb6_027z == 3.0f);
        if (_2981) {
          float _2983 = _2808 * _2911;
          float _2984 = _2983 + cb6_027x;
          float _2985 = _2808 * _2914;
          float _2986 = _2985 + cb6_027x;
          float _2987 = _2808 * _2917;
          float _2988 = _2987 + cb6_027x;
          float _3001 = cb6_024x * _2984;
          float _3002 = mad(cb6_024y, _2986, _3001);
          float _3003 = mad(cb6_024z, _2988, _3002);
          float _3004 = cb6_025x * _2984;
          float _3005 = mad(cb6_025y, _2986, _3004);
          float _3006 = mad(cb6_025z, _2988, _3005);
          float _3007 = cb6_026x * _2984;
          float _3008 = mad(cb6_026y, _2986, _3007);
          float _3009 = mad(cb6_026z, _2988, _3008);
          float _3010 = _3003 * 1.7165110111236572f;
          float _3011 = mad(-0.3556419909000397f, _3006, _3010);
          float _3012 = mad(-0.2533459961414337f, _3009, _3011);
          float _3013 = _3003 * -0.6666929721832275f;
          float _3014 = mad(1.616502046585083f, _3006, _3013);
          float _3015 = mad(0.015768999233841896f, _3009, _3014);
          float _3016 = _3003 * 0.017643999308347702f;
          float _3017 = mad(-0.04278000071644783f, _3006, _3016);
          float _3018 = mad(0.9423050284385681f, _3009, _3017);
          float _3019 = min(80.0f, cb6_027y);
          float _3020 = 1.0f / _3019;
          float _3021 = _3020 * _3012;
          float _3022 = _3020 * _3015;
          float _3023 = _3020 * _3018;
          _3156 = _3021;
          _3157 = _3022;
          _3158 = _3023;
        } else {
          bool _3025 = (cb6_027z == 4.0f);
          if (_3025) {
            float _3027 = max(_2911, 0.0f);
            float _3028 = max(_2914, 0.0f);
            float _3029 = max(_2917, 0.0f);
            float _3030 = max(cb6_027y, 80.0f);
            float _3031 = _3030 * 0.0010000000474974513f;
            float _3044 = cb6_024x * _3027;
            float _3045 = mad(cb6_024y, _3028, _3044);
            float _3046 = mad(cb6_024z, _3029, _3045);
            float _3047 = cb6_025x * _3027;
            float _3048 = mad(cb6_025y, _3028, _3047);
            float _3049 = mad(cb6_025z, _3029, _3048);
            float _3050 = cb6_026x * _3027;
            float _3051 = mad(cb6_026y, _3028, _3050);
            float _3052 = mad(cb6_026z, _3029, _3051);
            float _3053 = _3046 * 1.7165110111236572f;
            float _3054 = mad(-0.3556419909000397f, _3049, _3053);
            float _3055 = mad(-0.2533459961414337f, _3052, _3054);
            float _3056 = _3046 * -0.6666929721832275f;
            float _3057 = mad(1.616502046585083f, _3049, _3056);
            float _3058 = mad(0.015768999233841896f, _3052, _3057);
            float _3059 = _3046 * 0.017643999308347702f;
            float _3060 = mad(-0.04278000071644783f, _3049, _3059);
            float _3061 = mad(0.9423050284385681f, _3052, _3060);
            float _3062 = _3055 * _3031;
            float _3063 = _3058 * _3031;
            float _3064 = _3061 * _3031;
            float _3065 = saturate(_3062);
            float _3066 = saturate(_3063);
            float _3067 = saturate(_3064);
            float _3068 = log2(_3065);
            float _3069 = log2(_3066);
            float _3070 = log2(_3067);
            float _3071 = _3068 * 0.1593017578125f;
            float _3072 = _3069 * 0.1593017578125f;
            float _3073 = _3070 * 0.1593017578125f;
            float _3074 = exp2(_3071);
            float _3075 = exp2(_3072);
            float _3076 = exp2(_3073);
            float _3077 = _3074 * 18.8515625f;
            float _3078 = _3075 * 18.8515625f;
            float _3079 = _3076 * 18.8515625f;
            float _3080 = _3077 + 0.8359375f;
            float _3081 = _3078 + 0.8359375f;
            float _3082 = _3079 + 0.8359375f;
            float _3083 = _3074 * 18.6875f;
            float _3084 = _3075 * 18.6875f;
            float _3085 = _3076 * 18.6875f;
            float _3086 = _3083 + 1.0f;
            float _3087 = _3084 + 1.0f;
            float _3088 = _3085 + 1.0f;
            float _3089 = _3080 / _3086;
            float _3090 = _3081 / _3087;
            float _3091 = _3082 / _3088;
            float _3092 = log2(_3089);
            float _3093 = log2(_3090);
            float _3094 = log2(_3091);
            float _3095 = _3092 * 78.84375f;
            float _3096 = _3093 * 78.84375f;
            float _3097 = _3094 * 78.84375f;
            float _3098 = exp2(_3095);
            float _3099 = exp2(_3096);
            float _3100 = exp2(_3097);
            float _3101 = saturate(_3098);
            float _3102 = saturate(_3099);
            float _3103 = saturate(_3100);
            _3156 = _3101;
            _3157 = _3102;
            _3158 = _3103;
          } else {
            float _3105 = _2808 * _2911;
            float _3106 = _3105 + cb6_027x;
            float _3107 = _2808 * _2914;
            float _3108 = _3107 + cb6_027x;
            float _3109 = _2808 * _2917;
            float _3110 = _3109 + cb6_027x;
            float _3111 = max(_3106, _3108);
            float _3112 = max(_3111, _3110);
            float _3113 = log2(_3112);
            float _3114 = _3113 * 0.5f;
            float _3115 = _3114 + 2.0f;
            float _3116 = min(_3115, 7.0f);
            float _3117 = max(_3116, 0.0f);
            int _3118 = int(_3117);
            float _3119 = float((int)(_3118));
            float _3120 = _3117 - _3119;
            int _3121 = _3118 + 1;
            uint _3122 = _3121 * 3;
            uint _3123 = 0u + _3122;
            float _3125 = _global_2[_3123];
            uint _3126 = _3121 * 3;
            uint _3127 = 1u + _3126;
            float _3129 = _global_2[_3127];
            uint _3130 = _3121 * 3;
            uint _3131 = 2u + _3130;
            float _3133 = _global_2[_3131];
            uint _3134 = _3118 * 3;
            uint _3135 = 0u + _3134;
            float _3137 = _global_2[_3135];
            uint _3138 = _3118 * 3;
            uint _3139 = 1u + _3138;
            float _3141 = _global_2[_3139];
            uint _3142 = _3118 * 3;
            uint _3143 = 2u + _3142;
            float _3145 = _global_2[_3143];
            float _3146 = _3125 - _3137;
            float _3147 = _3129 - _3141;
            float _3148 = _3133 - _3145;
            float _3149 = _3146 * _3120;
            float _3150 = _3147 * _3120;
            float _3151 = _3148 * _3120;
            float _3152 = _3149 + _3137;
            float _3153 = _3150 + _3141;
            float _3154 = _3151 + _3145;
            _3156 = _3152;
            _3157 = _3153;
            _3158 = _3154;
          }
        }
      }
    }
  }
  float _3161 = cb6_040x * _3156;
  float _3162 = cb6_040x * _3157;
  float _3163 = cb6_040x * _3158;
  bool _3166 = (cb6_039y == 0);
  if (_3166) {
    bool _3170 = (cb6_038x == 0);
    if (!_3170) {
      bool _3174 = (cb6_030x > 0.0f);
      if (_3174) {
        int _3178 = cb6_030w & 15;
        int _3179 = (uint)((int)(cb6_030w)) >> 4;
        int _3180 = _3179 & 15;
        bool _3181 = ((uint)_3178 < (uint)2);
        if (_3181) {
          float _3183 = max(_3161, _3162);
          float _3184 = max(_3183, _3163);
          float _3185 = max(_3184, 9.999999974752427e-07f);
          float _3186 = _3185 * 1.9047620296478271f;
          float _3187 = 5.809524059295654f - _3186;
          float _3188 = _3187 * _3185;
          float _3189 = _3188 + -0.42976200580596924f;
          float _3190 = _3189 * 0.25f;
          float _3191 = 1.0f - _3185;
          float _3192 = abs(_3191);
          bool _3193 = (_3192 < 0.5249999761581421f);
          float _3194 = saturate(_3185);
          float _3195 = select(_3193, _3190, _3194);
          float _3196 = _3195 / _3185;
          float _3197 = _3196 * _3161;
          float _3198 = _3196 * _3162;
          float _3199 = _3196 * _3163;
          _3201 = _3197;
          _3202 = _3198;
          _3203 = _3199;
          _3204 = _3196;
        } else {
          _3201 = _3161;
          _3202 = _3162;
          _3203 = _3163;
          _3204 = 1.0f;
        }
        bool _3205 = (_3178 == 0);
        if (!_3205) {
          bool _3207 = (_3178 == 1);
          if (!_3207) {
            bool _3209 = (_3178 == 2);
            if (_3209) {
              bool _3211 = (_3201 > 0.010591000318527222f);
              bool _3212 = (_3202 > 0.010591000318527222f);
              bool _3213 = (_3203 > 0.010591000318527222f);
              float _3214 = _3201 * 5.555555820465088f;
              float _3215 = _3202 * 5.555555820465088f;
              float _3216 = _3203 * 5.555555820465088f;
              float _3217 = _3214 + 0.052271999418735504f;
              float _3218 = _3215 + 0.052271999418735504f;
              float _3219 = _3216 + 0.052271999418735504f;
              float _3220 = log2(_3217);
              float _3221 = log2(_3218);
              float _3222 = log2(_3219);
              float _3223 = _3220 * 0.07441160827875137f;
              float _3224 = _3221 * 0.07441160827875137f;
              float _3225 = _3222 * 0.07441160827875137f;
              float _3226 = _3223 + 0.3855369985103607f;
              float _3227 = _3224 + 0.3855369985103607f;
              float _3228 = _3225 + 0.3855369985103607f;
              float _3229 = _3201 * 5.367654800415039f;
              float _3230 = _3202 * 5.367654800415039f;
              float _3231 = _3203 * 5.367654800415039f;
              float _3232 = _3229 + 0.09280899912118912f;
              float _3233 = _3230 + 0.09280899912118912f;
              float _3234 = _3231 + 0.09280899912118912f;
              float _3235 = select(_3211, _3226, _3232);
              float _3236 = select(_3212, _3227, _3233);
              float _3237 = select(_3213, _3228, _3234);
              _3267 = _3235;
              _3268 = _3236;
              _3269 = _3237;
            } else {
              _3267 = _3201;
              _3268 = _3202;
              _3269 = _3203;
            }
          } else {
            bool _3239 = (_3201 <= 0.0031308000907301903f);
            bool _3240 = (_3202 <= 0.0031308000907301903f);
            bool _3241 = (_3203 <= 0.0031308000907301903f);
            float _3242 = _3201 * 12.920000076293945f;
            float _3243 = _3202 * 12.920000076293945f;
            float _3244 = _3203 * 12.920000076293945f;
            float _3245 = abs(_3201);
            float _3246 = abs(_3202);
            float _3247 = abs(_3203);
            float _3248 = log2(_3245);
            float _3249 = log2(_3246);
            float _3250 = log2(_3247);
            float _3251 = _3248 * 0.4166666567325592f;
            float _3252 = _3249 * 0.4166666567325592f;
            float _3253 = _3250 * 0.4166666567325592f;
            float _3254 = exp2(_3251);
            float _3255 = exp2(_3252);
            float _3256 = exp2(_3253);
            float _3257 = _3254 * 1.0549999475479126f;
            float _3258 = _3255 * 1.0549999475479126f;
            float _3259 = _3256 * 1.0549999475479126f;
            float _3260 = _3257 + -0.054999999701976776f;
            float _3261 = _3258 + -0.054999999701976776f;
            float _3262 = _3259 + -0.054999999701976776f;
            float _3263 = select(_3239, _3242, _3260);
            float _3264 = select(_3240, _3243, _3261);
            float _3265 = select(_3241, _3244, _3262);
            _3267 = _3263;
            _3268 = _3264;
            _3269 = _3265;
          }
        } else {
          _3267 = _3201;
          _3268 = _3202;
          _3269 = _3203;
        }
        float _3270 = cb6_030x * _3267;
        float _3271 = cb6_030x * _3268;
        float _3272 = cb6_030x * _3269;
        float _3274 = _3270 + cb6_030y;
        float _3275 = _3271 + cb6_030y;
        float _3276 = _3272 + cb6_030y;
        float4 _3278 = t0[0u].SampleLevel(s0, float3(_3274, _3275, _3276), 0.0f);
        bool _3282 = (_3180 == 0);
        if (!_3282) {
          bool _3284 = (_3180 == 1);
          if (!_3284) {
            bool _3286 = (_3180 == 2);
            if (_3286) {
              bool _3288 = (_3278.x > 0.1496579945087433f);
              bool _3289 = (_3278.y > 0.1496579945087433f);
              bool _3290 = (_3278.z > 0.1496579945087433f);
              float _3291 = _3278.x + -0.3855369985103607f;
              float _3292 = _3278.y + -0.3855369985103607f;
              float _3293 = _3278.z + -0.3855369985103607f;
              float _3294 = _3291 * 13.438764572143555f;
              float _3295 = _3292 * 13.438764572143555f;
              float _3296 = _3293 * 13.438764572143555f;
              float _3297 = exp2(_3294);
              float _3298 = exp2(_3295);
              float _3299 = exp2(_3296);
              float _3300 = _3297 + -2.0f;
              float _3301 = _3298 + -2.0f;
              float _3302 = _3299 + -2.0f;
              float _3303 = _3300 * 0.17999999225139618f;
              float _3304 = _3301 * 0.17999999225139618f;
              float _3305 = _3302 * 0.17999999225139618f;
              float _3306 = _3278.x + -0.09280899912118912f;
              float _3307 = _3278.y + -0.09280899912118912f;
              float _3308 = _3278.z + -0.09280899912118912f;
              float _3309 = _3306 * 0.1863010972738266f;
              float _3310 = _3307 * 0.1863010972738266f;
              float _3311 = _3308 * 0.1863010972738266f;
              float _3312 = select(_3288, _3303, _3309);
              float _3313 = select(_3289, _3304, _3310);
              float _3314 = select(_3290, _3305, _3311);
              _3344 = _3312;
              _3345 = _3313;
              _3346 = _3314;
            } else {
              _3344 = _3278.x;
              _3345 = _3278.y;
              _3346 = _3278.z;
            }
          } else {
            bool _3316 = (_3278.x <= 0.040449999272823334f);
            bool _3317 = (_3278.y <= 0.040449999272823334f);
            bool _3318 = (_3278.z <= 0.040449999272823334f);
            float _3319 = _3278.x * 0.07739938050508499f;
            float _3320 = _3278.y * 0.07739938050508499f;
            float _3321 = _3278.z * 0.07739938050508499f;
            float _3322 = _3278.x + 0.054999999701976776f;
            float _3323 = _3278.y + 0.054999999701976776f;
            float _3324 = _3278.z + 0.054999999701976776f;
            float _3325 = _3322 * 0.9478673338890076f;
            float _3326 = _3323 * 0.9478673338890076f;
            float _3327 = _3324 * 0.9478673338890076f;
            float _3328 = abs(_3325);
            float _3329 = abs(_3326);
            float _3330 = abs(_3327);
            float _3331 = log2(_3328);
            float _3332 = log2(_3329);
            float _3333 = log2(_3330);
            float _3334 = _3331 * 2.4000000953674316f;
            float _3335 = _3332 * 2.4000000953674316f;
            float _3336 = _3333 * 2.4000000953674316f;
            float _3337 = exp2(_3334);
            float _3338 = exp2(_3335);
            float _3339 = exp2(_3336);
            float _3340 = select(_3316, _3319, _3337);
            float _3341 = select(_3317, _3320, _3338);
            float _3342 = select(_3318, _3321, _3339);
            _3344 = _3340;
            _3345 = _3341;
            _3346 = _3342;
          }
        } else {
          _3344 = _3278.x;
          _3345 = _3278.y;
          _3346 = _3278.z;
        }
        float _3347 = _3344 / _3204;
        float _3348 = _3345 / _3204;
        float _3349 = _3346 / _3204;
        _3351 = _3347;
        _3352 = _3348;
        _3353 = _3349;
      } else {
        _3351 = _3161;
        _3352 = _3162;
        _3353 = _3163;
      }
      float _3356 = cb6_030z * _3351;
      float _3357 = cb6_030z * _3352;
      float _3358 = cb6_030z * _3353;
      bool _3361 = ((uint)cb6_038x > (uint)1);
      if (_3361) {
        bool _3365 = (cb6_031x > 0.0f);
        if (_3365) {
          int _3369 = cb6_031w & 15;
          int _3370 = (uint)((int)(cb6_031w)) >> 4;
          int _3371 = _3370 & 15;
          bool _3372 = ((uint)_3369 < (uint)2);
          if (_3372) {
            float _3374 = max(_3161, _3162);
            float _3375 = max(_3374, _3163);
            float _3376 = max(_3375, 9.999999974752427e-07f);
            float _3377 = _3376 * 1.9047620296478271f;
            float _3378 = 5.809524059295654f - _3377;
            float _3379 = _3378 * _3376;
            float _3380 = _3379 + -0.42976200580596924f;
            float _3381 = _3380 * 0.25f;
            float _3382 = 1.0f - _3376;
            float _3383 = abs(_3382);
            bool _3384 = (_3383 < 0.5249999761581421f);
            float _3385 = saturate(_3376);
            float _3386 = select(_3384, _3381, _3385);
            float _3387 = _3386 / _3376;
            float _3388 = _3387 * _3161;
            float _3389 = _3387 * _3162;
            float _3390 = _3387 * _3163;
            _3392 = _3388;
            _3393 = _3389;
            _3394 = _3390;
            _3395 = _3387;
          } else {
            _3392 = _3161;
            _3393 = _3162;
            _3394 = _3163;
            _3395 = 1.0f;
          }
          bool _3396 = (_3369 == 0);
          if (!_3396) {
            bool _3398 = (_3369 == 1);
            if (!_3398) {
              bool _3400 = (_3369 == 2);
              if (_3400) {
                bool _3402 = (_3392 > 0.010591000318527222f);
                bool _3403 = (_3393 > 0.010591000318527222f);
                bool _3404 = (_3394 > 0.010591000318527222f);
                float _3405 = _3392 * 5.555555820465088f;
                float _3406 = _3393 * 5.555555820465088f;
                float _3407 = _3394 * 5.555555820465088f;
                float _3408 = _3405 + 0.052271999418735504f;
                float _3409 = _3406 + 0.052271999418735504f;
                float _3410 = _3407 + 0.052271999418735504f;
                float _3411 = log2(_3408);
                float _3412 = log2(_3409);
                float _3413 = log2(_3410);
                float _3414 = _3411 * 0.07441160827875137f;
                float _3415 = _3412 * 0.07441160827875137f;
                float _3416 = _3413 * 0.07441160827875137f;
                float _3417 = _3414 + 0.3855369985103607f;
                float _3418 = _3415 + 0.3855369985103607f;
                float _3419 = _3416 + 0.3855369985103607f;
                float _3420 = _3392 * 5.367654800415039f;
                float _3421 = _3393 * 5.367654800415039f;
                float _3422 = _3394 * 5.367654800415039f;
                float _3423 = _3420 + 0.09280899912118912f;
                float _3424 = _3421 + 0.09280899912118912f;
                float _3425 = _3422 + 0.09280899912118912f;
                float _3426 = select(_3402, _3417, _3423);
                float _3427 = select(_3403, _3418, _3424);
                float _3428 = select(_3404, _3419, _3425);
                _3458 = _3426;
                _3459 = _3427;
                _3460 = _3428;
              } else {
                _3458 = _3392;
                _3459 = _3393;
                _3460 = _3394;
              }
            } else {
              bool _3430 = (_3392 <= 0.0031308000907301903f);
              bool _3431 = (_3393 <= 0.0031308000907301903f);
              bool _3432 = (_3394 <= 0.0031308000907301903f);
              float _3433 = _3392 * 12.920000076293945f;
              float _3434 = _3393 * 12.920000076293945f;
              float _3435 = _3394 * 12.920000076293945f;
              float _3436 = abs(_3392);
              float _3437 = abs(_3393);
              float _3438 = abs(_3394);
              float _3439 = log2(_3436);
              float _3440 = log2(_3437);
              float _3441 = log2(_3438);
              float _3442 = _3439 * 0.4166666567325592f;
              float _3443 = _3440 * 0.4166666567325592f;
              float _3444 = _3441 * 0.4166666567325592f;
              float _3445 = exp2(_3442);
              float _3446 = exp2(_3443);
              float _3447 = exp2(_3444);
              float _3448 = _3445 * 1.0549999475479126f;
              float _3449 = _3446 * 1.0549999475479126f;
              float _3450 = _3447 * 1.0549999475479126f;
              float _3451 = _3448 + -0.054999999701976776f;
              float _3452 = _3449 + -0.054999999701976776f;
              float _3453 = _3450 + -0.054999999701976776f;
              float _3454 = select(_3430, _3433, _3451);
              float _3455 = select(_3431, _3434, _3452);
              float _3456 = select(_3432, _3435, _3453);
              _3458 = _3454;
              _3459 = _3455;
              _3460 = _3456;
            }
          } else {
            _3458 = _3392;
            _3459 = _3393;
            _3460 = _3394;
          }
          float _3461 = cb6_031x * _3458;
          float _3462 = cb6_031x * _3459;
          float _3463 = cb6_031x * _3460;
          float _3465 = _3461 + cb6_031y;
          float _3466 = _3462 + cb6_031y;
          float _3467 = _3463 + cb6_031y;
          float4 _3469 = t0[1u].SampleLevel(s0, float3(_3465, _3466, _3467), 0.0f);
          bool _3473 = (_3371 == 0);
          if (!_3473) {
            bool _3475 = (_3371 == 1);
            if (!_3475) {
              bool _3477 = (_3371 == 2);
              if (_3477) {
                bool _3479 = (_3469.x > 0.1496579945087433f);
                bool _3480 = (_3469.y > 0.1496579945087433f);
                bool _3481 = (_3469.z > 0.1496579945087433f);
                float _3482 = _3469.x + -0.3855369985103607f;
                float _3483 = _3469.y + -0.3855369985103607f;
                float _3484 = _3469.z + -0.3855369985103607f;
                float _3485 = _3482 * 13.438764572143555f;
                float _3486 = _3483 * 13.438764572143555f;
                float _3487 = _3484 * 13.438764572143555f;
                float _3488 = exp2(_3485);
                float _3489 = exp2(_3486);
                float _3490 = exp2(_3487);
                float _3491 = _3488 + -2.0f;
                float _3492 = _3489 + -2.0f;
                float _3493 = _3490 + -2.0f;
                float _3494 = _3491 * 0.17999999225139618f;
                float _3495 = _3492 * 0.17999999225139618f;
                float _3496 = _3493 * 0.17999999225139618f;
                float _3497 = _3469.x + -0.09280899912118912f;
                float _3498 = _3469.y + -0.09280899912118912f;
                float _3499 = _3469.z + -0.09280899912118912f;
                float _3500 = _3497 * 0.1863010972738266f;
                float _3501 = _3498 * 0.1863010972738266f;
                float _3502 = _3499 * 0.1863010972738266f;
                float _3503 = select(_3479, _3494, _3500);
                float _3504 = select(_3480, _3495, _3501);
                float _3505 = select(_3481, _3496, _3502);
                _3535 = _3503;
                _3536 = _3504;
                _3537 = _3505;
              } else {
                _3535 = _3469.x;
                _3536 = _3469.y;
                _3537 = _3469.z;
              }
            } else {
              bool _3507 = (_3469.x <= 0.040449999272823334f);
              bool _3508 = (_3469.y <= 0.040449999272823334f);
              bool _3509 = (_3469.z <= 0.040449999272823334f);
              float _3510 = _3469.x * 0.07739938050508499f;
              float _3511 = _3469.y * 0.07739938050508499f;
              float _3512 = _3469.z * 0.07739938050508499f;
              float _3513 = _3469.x + 0.054999999701976776f;
              float _3514 = _3469.y + 0.054999999701976776f;
              float _3515 = _3469.z + 0.054999999701976776f;
              float _3516 = _3513 * 0.9478673338890076f;
              float _3517 = _3514 * 0.9478673338890076f;
              float _3518 = _3515 * 0.9478673338890076f;
              float _3519 = abs(_3516);
              float _3520 = abs(_3517);
              float _3521 = abs(_3518);
              float _3522 = log2(_3519);
              float _3523 = log2(_3520);
              float _3524 = log2(_3521);
              float _3525 = _3522 * 2.4000000953674316f;
              float _3526 = _3523 * 2.4000000953674316f;
              float _3527 = _3524 * 2.4000000953674316f;
              float _3528 = exp2(_3525);
              float _3529 = exp2(_3526);
              float _3530 = exp2(_3527);
              float _3531 = select(_3507, _3510, _3528);
              float _3532 = select(_3508, _3511, _3529);
              float _3533 = select(_3509, _3512, _3530);
              _3535 = _3531;
              _3536 = _3532;
              _3537 = _3533;
            }
          } else {
            _3535 = _3469.x;
            _3536 = _3469.y;
            _3537 = _3469.z;
          }
          float _3538 = _3535 / _3395;
          float _3539 = _3536 / _3395;
          float _3540 = _3537 / _3395;
          _3542 = _3538;
          _3543 = _3539;
          _3544 = _3540;
        } else {
          _3542 = _3161;
          _3543 = _3162;
          _3544 = _3163;
        }
        float _3547 = cb6_031z * _3542;
        float _3548 = cb6_031z * _3543;
        float _3549 = cb6_031z * _3544;
        float _3550 = _3547 + _3356;
        float _3551 = _3548 + _3357;
        float _3552 = _3549 + _3358;
        _3554 = _3550;
        _3555 = _3551;
        _3556 = _3552;
      } else {
        _3554 = _3356;
        _3555 = _3357;
        _3556 = _3358;
      }
      bool _3559 = ((uint)cb6_038x > (uint)2);
      if (_3559) {
        bool _3563 = (cb6_032x > 0.0f);
        if (_3563) {
          int _3567 = cb6_032w & 15;
          int _3568 = (uint)((int)(cb6_032w)) >> 4;
          int _3569 = _3568 & 15;
          bool _3570 = ((uint)_3567 < (uint)2);
          if (_3570) {
            float _3572 = max(_3161, _3162);
            float _3573 = max(_3572, _3163);
            float _3574 = max(_3573, 9.999999974752427e-07f);
            float _3575 = _3574 * 1.9047620296478271f;
            float _3576 = 5.809524059295654f - _3575;
            float _3577 = _3576 * _3574;
            float _3578 = _3577 + -0.42976200580596924f;
            float _3579 = _3578 * 0.25f;
            float _3580 = 1.0f - _3574;
            float _3581 = abs(_3580);
            bool _3582 = (_3581 < 0.5249999761581421f);
            float _3583 = saturate(_3574);
            float _3584 = select(_3582, _3579, _3583);
            float _3585 = _3584 / _3574;
            float _3586 = _3585 * _3161;
            float _3587 = _3585 * _3162;
            float _3588 = _3585 * _3163;
            _3590 = _3586;
            _3591 = _3587;
            _3592 = _3588;
            _3593 = _3585;
          } else {
            _3590 = _3161;
            _3591 = _3162;
            _3592 = _3163;
            _3593 = 1.0f;
          }
          bool _3594 = (_3567 == 0);
          if (!_3594) {
            bool _3596 = (_3567 == 1);
            if (!_3596) {
              bool _3598 = (_3567 == 2);
              if (_3598) {
                bool _3600 = (_3590 > 0.010591000318527222f);
                bool _3601 = (_3591 > 0.010591000318527222f);
                bool _3602 = (_3592 > 0.010591000318527222f);
                float _3603 = _3590 * 5.555555820465088f;
                float _3604 = _3591 * 5.555555820465088f;
                float _3605 = _3592 * 5.555555820465088f;
                float _3606 = _3603 + 0.052271999418735504f;
                float _3607 = _3604 + 0.052271999418735504f;
                float _3608 = _3605 + 0.052271999418735504f;
                float _3609 = log2(_3606);
                float _3610 = log2(_3607);
                float _3611 = log2(_3608);
                float _3612 = _3609 * 0.07441160827875137f;
                float _3613 = _3610 * 0.07441160827875137f;
                float _3614 = _3611 * 0.07441160827875137f;
                float _3615 = _3612 + 0.3855369985103607f;
                float _3616 = _3613 + 0.3855369985103607f;
                float _3617 = _3614 + 0.3855369985103607f;
                float _3618 = _3590 * 5.367654800415039f;
                float _3619 = _3591 * 5.367654800415039f;
                float _3620 = _3592 * 5.367654800415039f;
                float _3621 = _3618 + 0.09280899912118912f;
                float _3622 = _3619 + 0.09280899912118912f;
                float _3623 = _3620 + 0.09280899912118912f;
                float _3624 = select(_3600, _3615, _3621);
                float _3625 = select(_3601, _3616, _3622);
                float _3626 = select(_3602, _3617, _3623);
                _3656 = _3624;
                _3657 = _3625;
                _3658 = _3626;
              } else {
                _3656 = _3590;
                _3657 = _3591;
                _3658 = _3592;
              }
            } else {
              bool _3628 = (_3590 <= 0.0031308000907301903f);
              bool _3629 = (_3591 <= 0.0031308000907301903f);
              bool _3630 = (_3592 <= 0.0031308000907301903f);
              float _3631 = _3590 * 12.920000076293945f;
              float _3632 = _3591 * 12.920000076293945f;
              float _3633 = _3592 * 12.920000076293945f;
              float _3634 = abs(_3590);
              float _3635 = abs(_3591);
              float _3636 = abs(_3592);
              float _3637 = log2(_3634);
              float _3638 = log2(_3635);
              float _3639 = log2(_3636);
              float _3640 = _3637 * 0.4166666567325592f;
              float _3641 = _3638 * 0.4166666567325592f;
              float _3642 = _3639 * 0.4166666567325592f;
              float _3643 = exp2(_3640);
              float _3644 = exp2(_3641);
              float _3645 = exp2(_3642);
              float _3646 = _3643 * 1.0549999475479126f;
              float _3647 = _3644 * 1.0549999475479126f;
              float _3648 = _3645 * 1.0549999475479126f;
              float _3649 = _3646 + -0.054999999701976776f;
              float _3650 = _3647 + -0.054999999701976776f;
              float _3651 = _3648 + -0.054999999701976776f;
              float _3652 = select(_3628, _3631, _3649);
              float _3653 = select(_3629, _3632, _3650);
              float _3654 = select(_3630, _3633, _3651);
              _3656 = _3652;
              _3657 = _3653;
              _3658 = _3654;
            }
          } else {
            _3656 = _3590;
            _3657 = _3591;
            _3658 = _3592;
          }
          float _3659 = cb6_032x * _3656;
          float _3660 = cb6_032x * _3657;
          float _3661 = cb6_032x * _3658;
          float _3663 = _3659 + cb6_032y;
          float _3664 = _3660 + cb6_032y;
          float _3665 = _3661 + cb6_032y;
          float4 _3667 = t0[2u].SampleLevel(s0, float3(_3663, _3664, _3665), 0.0f);
          bool _3671 = (_3569 == 0);
          if (!_3671) {
            bool _3673 = (_3569 == 1);
            if (!_3673) {
              bool _3675 = (_3569 == 2);
              if (_3675) {
                bool _3677 = (_3667.x > 0.1496579945087433f);
                bool _3678 = (_3667.y > 0.1496579945087433f);
                bool _3679 = (_3667.z > 0.1496579945087433f);
                float _3680 = _3667.x + -0.3855369985103607f;
                float _3681 = _3667.y + -0.3855369985103607f;
                float _3682 = _3667.z + -0.3855369985103607f;
                float _3683 = _3680 * 13.438764572143555f;
                float _3684 = _3681 * 13.438764572143555f;
                float _3685 = _3682 * 13.438764572143555f;
                float _3686 = exp2(_3683);
                float _3687 = exp2(_3684);
                float _3688 = exp2(_3685);
                float _3689 = _3686 + -2.0f;
                float _3690 = _3687 + -2.0f;
                float _3691 = _3688 + -2.0f;
                float _3692 = _3689 * 0.17999999225139618f;
                float _3693 = _3690 * 0.17999999225139618f;
                float _3694 = _3691 * 0.17999999225139618f;
                float _3695 = _3667.x + -0.09280899912118912f;
                float _3696 = _3667.y + -0.09280899912118912f;
                float _3697 = _3667.z + -0.09280899912118912f;
                float _3698 = _3695 * 0.1863010972738266f;
                float _3699 = _3696 * 0.1863010972738266f;
                float _3700 = _3697 * 0.1863010972738266f;
                float _3701 = select(_3677, _3692, _3698);
                float _3702 = select(_3678, _3693, _3699);
                float _3703 = select(_3679, _3694, _3700);
                _3733 = _3701;
                _3734 = _3702;
                _3735 = _3703;
              } else {
                _3733 = _3667.x;
                _3734 = _3667.y;
                _3735 = _3667.z;
              }
            } else {
              bool _3705 = (_3667.x <= 0.040449999272823334f);
              bool _3706 = (_3667.y <= 0.040449999272823334f);
              bool _3707 = (_3667.z <= 0.040449999272823334f);
              float _3708 = _3667.x * 0.07739938050508499f;
              float _3709 = _3667.y * 0.07739938050508499f;
              float _3710 = _3667.z * 0.07739938050508499f;
              float _3711 = _3667.x + 0.054999999701976776f;
              float _3712 = _3667.y + 0.054999999701976776f;
              float _3713 = _3667.z + 0.054999999701976776f;
              float _3714 = _3711 * 0.9478673338890076f;
              float _3715 = _3712 * 0.9478673338890076f;
              float _3716 = _3713 * 0.9478673338890076f;
              float _3717 = abs(_3714);
              float _3718 = abs(_3715);
              float _3719 = abs(_3716);
              float _3720 = log2(_3717);
              float _3721 = log2(_3718);
              float _3722 = log2(_3719);
              float _3723 = _3720 * 2.4000000953674316f;
              float _3724 = _3721 * 2.4000000953674316f;
              float _3725 = _3722 * 2.4000000953674316f;
              float _3726 = exp2(_3723);
              float _3727 = exp2(_3724);
              float _3728 = exp2(_3725);
              float _3729 = select(_3705, _3708, _3726);
              float _3730 = select(_3706, _3709, _3727);
              float _3731 = select(_3707, _3710, _3728);
              _3733 = _3729;
              _3734 = _3730;
              _3735 = _3731;
            }
          } else {
            _3733 = _3667.x;
            _3734 = _3667.y;
            _3735 = _3667.z;
          }
          float _3736 = _3733 / _3593;
          float _3737 = _3734 / _3593;
          float _3738 = _3735 / _3593;
          _3740 = _3736;
          _3741 = _3737;
          _3742 = _3738;
        } else {
          _3740 = _3161;
          _3741 = _3162;
          _3742 = _3163;
        }
        float _3745 = cb6_032z * _3740;
        float _3746 = cb6_032z * _3741;
        float _3747 = cb6_032z * _3742;
        float _3748 = _3745 + _3554;
        float _3749 = _3746 + _3555;
        float _3750 = _3747 + _3556;
        _3752 = _3748;
        _3753 = _3749;
        _3754 = _3750;
      } else {
        _3752 = _3554;
        _3753 = _3555;
        _3754 = _3556;
      }
      bool _3757 = ((uint)cb6_038x > (uint)3);
      if (_3757) {
        bool _3761 = (cb6_033x > 0.0f);
        if (_3761) {
          int _3765 = cb6_033w & 15;
          int _3766 = (uint)((int)(cb6_033w)) >> 4;
          int _3767 = _3766 & 15;
          bool _3768 = ((uint)_3765 < (uint)2);
          if (_3768) {
            float _3770 = max(_3161, _3162);
            float _3771 = max(_3770, _3163);
            float _3772 = max(_3771, 9.999999974752427e-07f);
            float _3773 = _3772 * 1.9047620296478271f;
            float _3774 = 5.809524059295654f - _3773;
            float _3775 = _3774 * _3772;
            float _3776 = _3775 + -0.42976200580596924f;
            float _3777 = _3776 * 0.25f;
            float _3778 = 1.0f - _3772;
            float _3779 = abs(_3778);
            bool _3780 = (_3779 < 0.5249999761581421f);
            float _3781 = saturate(_3772);
            float _3782 = select(_3780, _3777, _3781);
            float _3783 = _3782 / _3772;
            float _3784 = _3783 * _3161;
            float _3785 = _3783 * _3162;
            float _3786 = _3783 * _3163;
            _3788 = _3784;
            _3789 = _3785;
            _3790 = _3786;
            _3791 = _3783;
          } else {
            _3788 = _3161;
            _3789 = _3162;
            _3790 = _3163;
            _3791 = 1.0f;
          }
          bool _3792 = (_3765 == 0);
          if (!_3792) {
            bool _3794 = (_3765 == 1);
            if (!_3794) {
              bool _3796 = (_3765 == 2);
              if (_3796) {
                bool _3798 = (_3788 > 0.010591000318527222f);
                bool _3799 = (_3789 > 0.010591000318527222f);
                bool _3800 = (_3790 > 0.010591000318527222f);
                float _3801 = _3788 * 5.555555820465088f;
                float _3802 = _3789 * 5.555555820465088f;
                float _3803 = _3790 * 5.555555820465088f;
                float _3804 = _3801 + 0.052271999418735504f;
                float _3805 = _3802 + 0.052271999418735504f;
                float _3806 = _3803 + 0.052271999418735504f;
                float _3807 = log2(_3804);
                float _3808 = log2(_3805);
                float _3809 = log2(_3806);
                float _3810 = _3807 * 0.07441160827875137f;
                float _3811 = _3808 * 0.07441160827875137f;
                float _3812 = _3809 * 0.07441160827875137f;
                float _3813 = _3810 + 0.3855369985103607f;
                float _3814 = _3811 + 0.3855369985103607f;
                float _3815 = _3812 + 0.3855369985103607f;
                float _3816 = _3788 * 5.367654800415039f;
                float _3817 = _3789 * 5.367654800415039f;
                float _3818 = _3790 * 5.367654800415039f;
                float _3819 = _3816 + 0.09280899912118912f;
                float _3820 = _3817 + 0.09280899912118912f;
                float _3821 = _3818 + 0.09280899912118912f;
                float _3822 = select(_3798, _3813, _3819);
                float _3823 = select(_3799, _3814, _3820);
                float _3824 = select(_3800, _3815, _3821);
                _3854 = _3822;
                _3855 = _3823;
                _3856 = _3824;
              } else {
                _3854 = _3788;
                _3855 = _3789;
                _3856 = _3790;
              }
            } else {
              bool _3826 = (_3788 <= 0.0031308000907301903f);
              bool _3827 = (_3789 <= 0.0031308000907301903f);
              bool _3828 = (_3790 <= 0.0031308000907301903f);
              float _3829 = _3788 * 12.920000076293945f;
              float _3830 = _3789 * 12.920000076293945f;
              float _3831 = _3790 * 12.920000076293945f;
              float _3832 = abs(_3788);
              float _3833 = abs(_3789);
              float _3834 = abs(_3790);
              float _3835 = log2(_3832);
              float _3836 = log2(_3833);
              float _3837 = log2(_3834);
              float _3838 = _3835 * 0.4166666567325592f;
              float _3839 = _3836 * 0.4166666567325592f;
              float _3840 = _3837 * 0.4166666567325592f;
              float _3841 = exp2(_3838);
              float _3842 = exp2(_3839);
              float _3843 = exp2(_3840);
              float _3844 = _3841 * 1.0549999475479126f;
              float _3845 = _3842 * 1.0549999475479126f;
              float _3846 = _3843 * 1.0549999475479126f;
              float _3847 = _3844 + -0.054999999701976776f;
              float _3848 = _3845 + -0.054999999701976776f;
              float _3849 = _3846 + -0.054999999701976776f;
              float _3850 = select(_3826, _3829, _3847);
              float _3851 = select(_3827, _3830, _3848);
              float _3852 = select(_3828, _3831, _3849);
              _3854 = _3850;
              _3855 = _3851;
              _3856 = _3852;
            }
          } else {
            _3854 = _3788;
            _3855 = _3789;
            _3856 = _3790;
          }
          float _3857 = cb6_033x * _3854;
          float _3858 = cb6_033x * _3855;
          float _3859 = cb6_033x * _3856;
          float _3861 = _3857 + cb6_033y;
          float _3862 = _3858 + cb6_033y;
          float _3863 = _3859 + cb6_033y;
          float4 _3865 = t0[3u].SampleLevel(s0, float3(_3861, _3862, _3863), 0.0f);
          bool _3869 = (_3767 == 0);
          if (!_3869) {
            bool _3871 = (_3767 == 1);
            if (!_3871) {
              bool _3873 = (_3767 == 2);
              if (_3873) {
                bool _3875 = (_3865.x > 0.1496579945087433f);
                bool _3876 = (_3865.y > 0.1496579945087433f);
                bool _3877 = (_3865.z > 0.1496579945087433f);
                float _3878 = _3865.x + -0.3855369985103607f;
                float _3879 = _3865.y + -0.3855369985103607f;
                float _3880 = _3865.z + -0.3855369985103607f;
                float _3881 = _3878 * 13.438764572143555f;
                float _3882 = _3879 * 13.438764572143555f;
                float _3883 = _3880 * 13.438764572143555f;
                float _3884 = exp2(_3881);
                float _3885 = exp2(_3882);
                float _3886 = exp2(_3883);
                float _3887 = _3884 + -2.0f;
                float _3888 = _3885 + -2.0f;
                float _3889 = _3886 + -2.0f;
                float _3890 = _3887 * 0.17999999225139618f;
                float _3891 = _3888 * 0.17999999225139618f;
                float _3892 = _3889 * 0.17999999225139618f;
                float _3893 = _3865.x + -0.09280899912118912f;
                float _3894 = _3865.y + -0.09280899912118912f;
                float _3895 = _3865.z + -0.09280899912118912f;
                float _3896 = _3893 * 0.1863010972738266f;
                float _3897 = _3894 * 0.1863010972738266f;
                float _3898 = _3895 * 0.1863010972738266f;
                float _3899 = select(_3875, _3890, _3896);
                float _3900 = select(_3876, _3891, _3897);
                float _3901 = select(_3877, _3892, _3898);
                _3931 = _3899;
                _3932 = _3900;
                _3933 = _3901;
              } else {
                _3931 = _3865.x;
                _3932 = _3865.y;
                _3933 = _3865.z;
              }
            } else {
              bool _3903 = (_3865.x <= 0.040449999272823334f);
              bool _3904 = (_3865.y <= 0.040449999272823334f);
              bool _3905 = (_3865.z <= 0.040449999272823334f);
              float _3906 = _3865.x * 0.07739938050508499f;
              float _3907 = _3865.y * 0.07739938050508499f;
              float _3908 = _3865.z * 0.07739938050508499f;
              float _3909 = _3865.x + 0.054999999701976776f;
              float _3910 = _3865.y + 0.054999999701976776f;
              float _3911 = _3865.z + 0.054999999701976776f;
              float _3912 = _3909 * 0.9478673338890076f;
              float _3913 = _3910 * 0.9478673338890076f;
              float _3914 = _3911 * 0.9478673338890076f;
              float _3915 = abs(_3912);
              float _3916 = abs(_3913);
              float _3917 = abs(_3914);
              float _3918 = log2(_3915);
              float _3919 = log2(_3916);
              float _3920 = log2(_3917);
              float _3921 = _3918 * 2.4000000953674316f;
              float _3922 = _3919 * 2.4000000953674316f;
              float _3923 = _3920 * 2.4000000953674316f;
              float _3924 = exp2(_3921);
              float _3925 = exp2(_3922);
              float _3926 = exp2(_3923);
              float _3927 = select(_3903, _3906, _3924);
              float _3928 = select(_3904, _3907, _3925);
              float _3929 = select(_3905, _3908, _3926);
              _3931 = _3927;
              _3932 = _3928;
              _3933 = _3929;
            }
          } else {
            _3931 = _3865.x;
            _3932 = _3865.y;
            _3933 = _3865.z;
          }
          float _3934 = _3931 / _3791;
          float _3935 = _3932 / _3791;
          float _3936 = _3933 / _3791;
          _3938 = _3934;
          _3939 = _3935;
          _3940 = _3936;
        } else {
          _3938 = _3161;
          _3939 = _3162;
          _3940 = _3163;
        }
        float _3943 = cb6_033z * _3938;
        float _3944 = cb6_033z * _3939;
        float _3945 = cb6_033z * _3940;
        float _3946 = _3943 + _3752;
        float _3947 = _3944 + _3753;
        float _3948 = _3945 + _3754;
        _3950 = _3946;
        _3951 = _3947;
        _3952 = _3948;
      } else {
        _3950 = _3752;
        _3951 = _3753;
        _3952 = _3754;
      }
      bool _3955 = ((uint)cb6_038x > (uint)4);
      if (_3955) {
        bool _3959 = (cb6_034x > 0.0f);
        if (_3959) {
          int _3963 = cb6_034w & 15;
          int _3964 = (uint)((int)(cb6_034w)) >> 4;
          int _3965 = _3964 & 15;
          bool _3966 = ((uint)_3963 < (uint)2);
          if (_3966) {
            float _3968 = max(_3161, _3162);
            float _3969 = max(_3968, _3163);
            float _3970 = max(_3969, 9.999999974752427e-07f);
            float _3971 = _3970 * 1.9047620296478271f;
            float _3972 = 5.809524059295654f - _3971;
            float _3973 = _3972 * _3970;
            float _3974 = _3973 + -0.42976200580596924f;
            float _3975 = _3974 * 0.25f;
            float _3976 = 1.0f - _3970;
            float _3977 = abs(_3976);
            bool _3978 = (_3977 < 0.5249999761581421f);
            float _3979 = saturate(_3970);
            float _3980 = select(_3978, _3975, _3979);
            float _3981 = _3980 / _3970;
            float _3982 = _3981 * _3161;
            float _3983 = _3981 * _3162;
            float _3984 = _3981 * _3163;
            _3986 = _3982;
            _3987 = _3983;
            _3988 = _3984;
            _3989 = _3981;
          } else {
            _3986 = _3161;
            _3987 = _3162;
            _3988 = _3163;
            _3989 = 1.0f;
          }
          bool _3990 = (_3963 == 0);
          if (!_3990) {
            bool _3992 = (_3963 == 1);
            if (!_3992) {
              bool _3994 = (_3963 == 2);
              if (_3994) {
                bool _3996 = (_3986 > 0.010591000318527222f);
                bool _3997 = (_3987 > 0.010591000318527222f);
                bool _3998 = (_3988 > 0.010591000318527222f);
                float _3999 = _3986 * 5.555555820465088f;
                float _4000 = _3987 * 5.555555820465088f;
                float _4001 = _3988 * 5.555555820465088f;
                float _4002 = _3999 + 0.052271999418735504f;
                float _4003 = _4000 + 0.052271999418735504f;
                float _4004 = _4001 + 0.052271999418735504f;
                float _4005 = log2(_4002);
                float _4006 = log2(_4003);
                float _4007 = log2(_4004);
                float _4008 = _4005 * 0.07441160827875137f;
                float _4009 = _4006 * 0.07441160827875137f;
                float _4010 = _4007 * 0.07441160827875137f;
                float _4011 = _4008 + 0.3855369985103607f;
                float _4012 = _4009 + 0.3855369985103607f;
                float _4013 = _4010 + 0.3855369985103607f;
                float _4014 = _3986 * 5.367654800415039f;
                float _4015 = _3987 * 5.367654800415039f;
                float _4016 = _3988 * 5.367654800415039f;
                float _4017 = _4014 + 0.09280899912118912f;
                float _4018 = _4015 + 0.09280899912118912f;
                float _4019 = _4016 + 0.09280899912118912f;
                float _4020 = select(_3996, _4011, _4017);
                float _4021 = select(_3997, _4012, _4018);
                float _4022 = select(_3998, _4013, _4019);
                _4052 = _4020;
                _4053 = _4021;
                _4054 = _4022;
              } else {
                _4052 = _3986;
                _4053 = _3987;
                _4054 = _3988;
              }
            } else {
              bool _4024 = (_3986 <= 0.0031308000907301903f);
              bool _4025 = (_3987 <= 0.0031308000907301903f);
              bool _4026 = (_3988 <= 0.0031308000907301903f);
              float _4027 = _3986 * 12.920000076293945f;
              float _4028 = _3987 * 12.920000076293945f;
              float _4029 = _3988 * 12.920000076293945f;
              float _4030 = abs(_3986);
              float _4031 = abs(_3987);
              float _4032 = abs(_3988);
              float _4033 = log2(_4030);
              float _4034 = log2(_4031);
              float _4035 = log2(_4032);
              float _4036 = _4033 * 0.4166666567325592f;
              float _4037 = _4034 * 0.4166666567325592f;
              float _4038 = _4035 * 0.4166666567325592f;
              float _4039 = exp2(_4036);
              float _4040 = exp2(_4037);
              float _4041 = exp2(_4038);
              float _4042 = _4039 * 1.0549999475479126f;
              float _4043 = _4040 * 1.0549999475479126f;
              float _4044 = _4041 * 1.0549999475479126f;
              float _4045 = _4042 + -0.054999999701976776f;
              float _4046 = _4043 + -0.054999999701976776f;
              float _4047 = _4044 + -0.054999999701976776f;
              float _4048 = select(_4024, _4027, _4045);
              float _4049 = select(_4025, _4028, _4046);
              float _4050 = select(_4026, _4029, _4047);
              _4052 = _4048;
              _4053 = _4049;
              _4054 = _4050;
            }
          } else {
            _4052 = _3986;
            _4053 = _3987;
            _4054 = _3988;
          }
          float _4055 = cb6_034x * _4052;
          float _4056 = cb6_034x * _4053;
          float _4057 = cb6_034x * _4054;
          float _4059 = _4055 + cb6_034y;
          float _4060 = _4056 + cb6_034y;
          float _4061 = _4057 + cb6_034y;
          float4 _4063 = t0[4u].SampleLevel(s0, float3(_4059, _4060, _4061), 0.0f);
          bool _4067 = (_3965 == 0);
          if (!_4067) {
            bool _4069 = (_3965 == 1);
            if (!_4069) {
              bool _4071 = (_3965 == 2);
              if (_4071) {
                bool _4073 = (_4063.x > 0.1496579945087433f);
                bool _4074 = (_4063.y > 0.1496579945087433f);
                bool _4075 = (_4063.z > 0.1496579945087433f);
                float _4076 = _4063.x + -0.3855369985103607f;
                float _4077 = _4063.y + -0.3855369985103607f;
                float _4078 = _4063.z + -0.3855369985103607f;
                float _4079 = _4076 * 13.438764572143555f;
                float _4080 = _4077 * 13.438764572143555f;
                float _4081 = _4078 * 13.438764572143555f;
                float _4082 = exp2(_4079);
                float _4083 = exp2(_4080);
                float _4084 = exp2(_4081);
                float _4085 = _4082 + -2.0f;
                float _4086 = _4083 + -2.0f;
                float _4087 = _4084 + -2.0f;
                float _4088 = _4085 * 0.17999999225139618f;
                float _4089 = _4086 * 0.17999999225139618f;
                float _4090 = _4087 * 0.17999999225139618f;
                float _4091 = _4063.x + -0.09280899912118912f;
                float _4092 = _4063.y + -0.09280899912118912f;
                float _4093 = _4063.z + -0.09280899912118912f;
                float _4094 = _4091 * 0.1863010972738266f;
                float _4095 = _4092 * 0.1863010972738266f;
                float _4096 = _4093 * 0.1863010972738266f;
                float _4097 = select(_4073, _4088, _4094);
                float _4098 = select(_4074, _4089, _4095);
                float _4099 = select(_4075, _4090, _4096);
                _4129 = _4097;
                _4130 = _4098;
                _4131 = _4099;
              } else {
                _4129 = _4063.x;
                _4130 = _4063.y;
                _4131 = _4063.z;
              }
            } else {
              bool _4101 = (_4063.x <= 0.040449999272823334f);
              bool _4102 = (_4063.y <= 0.040449999272823334f);
              bool _4103 = (_4063.z <= 0.040449999272823334f);
              float _4104 = _4063.x * 0.07739938050508499f;
              float _4105 = _4063.y * 0.07739938050508499f;
              float _4106 = _4063.z * 0.07739938050508499f;
              float _4107 = _4063.x + 0.054999999701976776f;
              float _4108 = _4063.y + 0.054999999701976776f;
              float _4109 = _4063.z + 0.054999999701976776f;
              float _4110 = _4107 * 0.9478673338890076f;
              float _4111 = _4108 * 0.9478673338890076f;
              float _4112 = _4109 * 0.9478673338890076f;
              float _4113 = abs(_4110);
              float _4114 = abs(_4111);
              float _4115 = abs(_4112);
              float _4116 = log2(_4113);
              float _4117 = log2(_4114);
              float _4118 = log2(_4115);
              float _4119 = _4116 * 2.4000000953674316f;
              float _4120 = _4117 * 2.4000000953674316f;
              float _4121 = _4118 * 2.4000000953674316f;
              float _4122 = exp2(_4119);
              float _4123 = exp2(_4120);
              float _4124 = exp2(_4121);
              float _4125 = select(_4101, _4104, _4122);
              float _4126 = select(_4102, _4105, _4123);
              float _4127 = select(_4103, _4106, _4124);
              _4129 = _4125;
              _4130 = _4126;
              _4131 = _4127;
            }
          } else {
            _4129 = _4063.x;
            _4130 = _4063.y;
            _4131 = _4063.z;
          }
          float _4132 = _4129 / _3989;
          float _4133 = _4130 / _3989;
          float _4134 = _4131 / _3989;
          _4136 = _4132;
          _4137 = _4133;
          _4138 = _4134;
        } else {
          _4136 = _3161;
          _4137 = _3162;
          _4138 = _3163;
        }
        float _4141 = cb6_034z * _4136;
        float _4142 = cb6_034z * _4137;
        float _4143 = cb6_034z * _4138;
        float _4144 = _4141 + _3950;
        float _4145 = _4142 + _3951;
        float _4146 = _4143 + _3952;
        _4148 = _4144;
        _4149 = _4145;
        _4150 = _4146;
      } else {
        _4148 = _3950;
        _4149 = _3951;
        _4150 = _3952;
      }
      bool _4153 = ((uint)cb6_038x > (uint)5);
      if (_4153) {
        bool _4157 = (cb6_035x > 0.0f);
        if (_4157) {
          int _4161 = cb6_035w & 15;
          int _4162 = (uint)((int)(cb6_035w)) >> 4;
          int _4163 = _4162 & 15;
          bool _4164 = ((uint)_4161 < (uint)2);
          if (_4164) {
            float _4166 = max(_3161, _3162);
            float _4167 = max(_4166, _3163);
            float _4168 = max(_4167, 9.999999974752427e-07f);
            float _4169 = _4168 * 1.9047620296478271f;
            float _4170 = 5.809524059295654f - _4169;
            float _4171 = _4170 * _4168;
            float _4172 = _4171 + -0.42976200580596924f;
            float _4173 = _4172 * 0.25f;
            float _4174 = 1.0f - _4168;
            float _4175 = abs(_4174);
            bool _4176 = (_4175 < 0.5249999761581421f);
            float _4177 = saturate(_4168);
            float _4178 = select(_4176, _4173, _4177);
            float _4179 = _4178 / _4168;
            float _4180 = _4179 * _3161;
            float _4181 = _4179 * _3162;
            float _4182 = _4179 * _3163;
            _4184 = _4180;
            _4185 = _4181;
            _4186 = _4182;
            _4187 = _4179;
          } else {
            _4184 = _3161;
            _4185 = _3162;
            _4186 = _3163;
            _4187 = 1.0f;
          }
          bool _4188 = (_4161 == 0);
          if (!_4188) {
            bool _4190 = (_4161 == 1);
            if (!_4190) {
              bool _4192 = (_4161 == 2);
              if (_4192) {
                bool _4194 = (_4184 > 0.010591000318527222f);
                bool _4195 = (_4185 > 0.010591000318527222f);
                bool _4196 = (_4186 > 0.010591000318527222f);
                float _4197 = _4184 * 5.555555820465088f;
                float _4198 = _4185 * 5.555555820465088f;
                float _4199 = _4186 * 5.555555820465088f;
                float _4200 = _4197 + 0.052271999418735504f;
                float _4201 = _4198 + 0.052271999418735504f;
                float _4202 = _4199 + 0.052271999418735504f;
                float _4203 = log2(_4200);
                float _4204 = log2(_4201);
                float _4205 = log2(_4202);
                float _4206 = _4203 * 0.07441160827875137f;
                float _4207 = _4204 * 0.07441160827875137f;
                float _4208 = _4205 * 0.07441160827875137f;
                float _4209 = _4206 + 0.3855369985103607f;
                float _4210 = _4207 + 0.3855369985103607f;
                float _4211 = _4208 + 0.3855369985103607f;
                float _4212 = _4184 * 5.367654800415039f;
                float _4213 = _4185 * 5.367654800415039f;
                float _4214 = _4186 * 5.367654800415039f;
                float _4215 = _4212 + 0.09280899912118912f;
                float _4216 = _4213 + 0.09280899912118912f;
                float _4217 = _4214 + 0.09280899912118912f;
                float _4218 = select(_4194, _4209, _4215);
                float _4219 = select(_4195, _4210, _4216);
                float _4220 = select(_4196, _4211, _4217);
                _4250 = _4218;
                _4251 = _4219;
                _4252 = _4220;
              } else {
                _4250 = _4184;
                _4251 = _4185;
                _4252 = _4186;
              }
            } else {
              bool _4222 = (_4184 <= 0.0031308000907301903f);
              bool _4223 = (_4185 <= 0.0031308000907301903f);
              bool _4224 = (_4186 <= 0.0031308000907301903f);
              float _4225 = _4184 * 12.920000076293945f;
              float _4226 = _4185 * 12.920000076293945f;
              float _4227 = _4186 * 12.920000076293945f;
              float _4228 = abs(_4184);
              float _4229 = abs(_4185);
              float _4230 = abs(_4186);
              float _4231 = log2(_4228);
              float _4232 = log2(_4229);
              float _4233 = log2(_4230);
              float _4234 = _4231 * 0.4166666567325592f;
              float _4235 = _4232 * 0.4166666567325592f;
              float _4236 = _4233 * 0.4166666567325592f;
              float _4237 = exp2(_4234);
              float _4238 = exp2(_4235);
              float _4239 = exp2(_4236);
              float _4240 = _4237 * 1.0549999475479126f;
              float _4241 = _4238 * 1.0549999475479126f;
              float _4242 = _4239 * 1.0549999475479126f;
              float _4243 = _4240 + -0.054999999701976776f;
              float _4244 = _4241 + -0.054999999701976776f;
              float _4245 = _4242 + -0.054999999701976776f;
              float _4246 = select(_4222, _4225, _4243);
              float _4247 = select(_4223, _4226, _4244);
              float _4248 = select(_4224, _4227, _4245);
              _4250 = _4246;
              _4251 = _4247;
              _4252 = _4248;
            }
          } else {
            _4250 = _4184;
            _4251 = _4185;
            _4252 = _4186;
          }
          float _4253 = cb6_035x * _4250;
          float _4254 = cb6_035x * _4251;
          float _4255 = cb6_035x * _4252;
          float _4257 = _4253 + cb6_035y;
          float _4258 = _4254 + cb6_035y;
          float _4259 = _4255 + cb6_035y;
          float4 _4261 = t0[5u].SampleLevel(s0, float3(_4257, _4258, _4259), 0.0f);
          bool _4265 = (_4163 == 0);
          if (!_4265) {
            bool _4267 = (_4163 == 1);
            if (!_4267) {
              bool _4269 = (_4163 == 2);
              if (_4269) {
                bool _4271 = (_4261.x > 0.1496579945087433f);
                bool _4272 = (_4261.y > 0.1496579945087433f);
                bool _4273 = (_4261.z > 0.1496579945087433f);
                float _4274 = _4261.x + -0.3855369985103607f;
                float _4275 = _4261.y + -0.3855369985103607f;
                float _4276 = _4261.z + -0.3855369985103607f;
                float _4277 = _4274 * 13.438764572143555f;
                float _4278 = _4275 * 13.438764572143555f;
                float _4279 = _4276 * 13.438764572143555f;
                float _4280 = exp2(_4277);
                float _4281 = exp2(_4278);
                float _4282 = exp2(_4279);
                float _4283 = _4280 + -2.0f;
                float _4284 = _4281 + -2.0f;
                float _4285 = _4282 + -2.0f;
                float _4286 = _4283 * 0.17999999225139618f;
                float _4287 = _4284 * 0.17999999225139618f;
                float _4288 = _4285 * 0.17999999225139618f;
                float _4289 = _4261.x + -0.09280899912118912f;
                float _4290 = _4261.y + -0.09280899912118912f;
                float _4291 = _4261.z + -0.09280899912118912f;
                float _4292 = _4289 * 0.1863010972738266f;
                float _4293 = _4290 * 0.1863010972738266f;
                float _4294 = _4291 * 0.1863010972738266f;
                float _4295 = select(_4271, _4286, _4292);
                float _4296 = select(_4272, _4287, _4293);
                float _4297 = select(_4273, _4288, _4294);
                _4327 = _4295;
                _4328 = _4296;
                _4329 = _4297;
              } else {
                _4327 = _4261.x;
                _4328 = _4261.y;
                _4329 = _4261.z;
              }
            } else {
              bool _4299 = (_4261.x <= 0.040449999272823334f);
              bool _4300 = (_4261.y <= 0.040449999272823334f);
              bool _4301 = (_4261.z <= 0.040449999272823334f);
              float _4302 = _4261.x * 0.07739938050508499f;
              float _4303 = _4261.y * 0.07739938050508499f;
              float _4304 = _4261.z * 0.07739938050508499f;
              float _4305 = _4261.x + 0.054999999701976776f;
              float _4306 = _4261.y + 0.054999999701976776f;
              float _4307 = _4261.z + 0.054999999701976776f;
              float _4308 = _4305 * 0.9478673338890076f;
              float _4309 = _4306 * 0.9478673338890076f;
              float _4310 = _4307 * 0.9478673338890076f;
              float _4311 = abs(_4308);
              float _4312 = abs(_4309);
              float _4313 = abs(_4310);
              float _4314 = log2(_4311);
              float _4315 = log2(_4312);
              float _4316 = log2(_4313);
              float _4317 = _4314 * 2.4000000953674316f;
              float _4318 = _4315 * 2.4000000953674316f;
              float _4319 = _4316 * 2.4000000953674316f;
              float _4320 = exp2(_4317);
              float _4321 = exp2(_4318);
              float _4322 = exp2(_4319);
              float _4323 = select(_4299, _4302, _4320);
              float _4324 = select(_4300, _4303, _4321);
              float _4325 = select(_4301, _4304, _4322);
              _4327 = _4323;
              _4328 = _4324;
              _4329 = _4325;
            }
          } else {
            _4327 = _4261.x;
            _4328 = _4261.y;
            _4329 = _4261.z;
          }
          float _4330 = _4327 / _4187;
          float _4331 = _4328 / _4187;
          float _4332 = _4329 / _4187;
          _4334 = _4330;
          _4335 = _4331;
          _4336 = _4332;
        } else {
          _4334 = _3161;
          _4335 = _3162;
          _4336 = _3163;
        }
        float _4339 = cb6_035z * _4334;
        float _4340 = cb6_035z * _4335;
        float _4341 = cb6_035z * _4336;
        float _4342 = _4339 + _4148;
        float _4343 = _4340 + _4149;
        float _4344 = _4341 + _4150;
        _4346 = _4342;
        _4347 = _4343;
        _4348 = _4344;
      } else {
        _4346 = _4148;
        _4347 = _4149;
        _4348 = _4150;
      }
      bool _4351 = ((uint)cb6_038x > (uint)6);
      if (_4351) {
        bool _4355 = (cb6_036x > 0.0f);
        if (_4355) {
          int _4359 = cb6_036w & 15;
          int _4360 = (uint)((int)(cb6_036w)) >> 4;
          int _4361 = _4360 & 15;
          bool _4362 = ((uint)_4359 < (uint)2);
          if (_4362) {
            float _4364 = max(_3161, _3162);
            float _4365 = max(_4364, _3163);
            float _4366 = max(_4365, 9.999999974752427e-07f);
            float _4367 = _4366 * 1.9047620296478271f;
            float _4368 = 5.809524059295654f - _4367;
            float _4369 = _4368 * _4366;
            float _4370 = _4369 + -0.42976200580596924f;
            float _4371 = _4370 * 0.25f;
            float _4372 = 1.0f - _4366;
            float _4373 = abs(_4372);
            bool _4374 = (_4373 < 0.5249999761581421f);
            float _4375 = saturate(_4366);
            float _4376 = select(_4374, _4371, _4375);
            float _4377 = _4376 / _4366;
            float _4378 = _4377 * _3161;
            float _4379 = _4377 * _3162;
            float _4380 = _4377 * _3163;
            _4382 = _4378;
            _4383 = _4379;
            _4384 = _4380;
            _4385 = _4377;
          } else {
            _4382 = _3161;
            _4383 = _3162;
            _4384 = _3163;
            _4385 = 1.0f;
          }
          bool _4386 = (_4359 == 0);
          if (!_4386) {
            bool _4388 = (_4359 == 1);
            if (!_4388) {
              bool _4390 = (_4359 == 2);
              if (_4390) {
                bool _4392 = (_4382 > 0.010591000318527222f);
                bool _4393 = (_4383 > 0.010591000318527222f);
                bool _4394 = (_4384 > 0.010591000318527222f);
                float _4395 = _4382 * 5.555555820465088f;
                float _4396 = _4383 * 5.555555820465088f;
                float _4397 = _4384 * 5.555555820465088f;
                float _4398 = _4395 + 0.052271999418735504f;
                float _4399 = _4396 + 0.052271999418735504f;
                float _4400 = _4397 + 0.052271999418735504f;
                float _4401 = log2(_4398);
                float _4402 = log2(_4399);
                float _4403 = log2(_4400);
                float _4404 = _4401 * 0.07441160827875137f;
                float _4405 = _4402 * 0.07441160827875137f;
                float _4406 = _4403 * 0.07441160827875137f;
                float _4407 = _4404 + 0.3855369985103607f;
                float _4408 = _4405 + 0.3855369985103607f;
                float _4409 = _4406 + 0.3855369985103607f;
                float _4410 = _4382 * 5.367654800415039f;
                float _4411 = _4383 * 5.367654800415039f;
                float _4412 = _4384 * 5.367654800415039f;
                float _4413 = _4410 + 0.09280899912118912f;
                float _4414 = _4411 + 0.09280899912118912f;
                float _4415 = _4412 + 0.09280899912118912f;
                float _4416 = select(_4392, _4407, _4413);
                float _4417 = select(_4393, _4408, _4414);
                float _4418 = select(_4394, _4409, _4415);
                _4448 = _4416;
                _4449 = _4417;
                _4450 = _4418;
              } else {
                _4448 = _4382;
                _4449 = _4383;
                _4450 = _4384;
              }
            } else {
              bool _4420 = (_4382 <= 0.0031308000907301903f);
              bool _4421 = (_4383 <= 0.0031308000907301903f);
              bool _4422 = (_4384 <= 0.0031308000907301903f);
              float _4423 = _4382 * 12.920000076293945f;
              float _4424 = _4383 * 12.920000076293945f;
              float _4425 = _4384 * 12.920000076293945f;
              float _4426 = abs(_4382);
              float _4427 = abs(_4383);
              float _4428 = abs(_4384);
              float _4429 = log2(_4426);
              float _4430 = log2(_4427);
              float _4431 = log2(_4428);
              float _4432 = _4429 * 0.4166666567325592f;
              float _4433 = _4430 * 0.4166666567325592f;
              float _4434 = _4431 * 0.4166666567325592f;
              float _4435 = exp2(_4432);
              float _4436 = exp2(_4433);
              float _4437 = exp2(_4434);
              float _4438 = _4435 * 1.0549999475479126f;
              float _4439 = _4436 * 1.0549999475479126f;
              float _4440 = _4437 * 1.0549999475479126f;
              float _4441 = _4438 + -0.054999999701976776f;
              float _4442 = _4439 + -0.054999999701976776f;
              float _4443 = _4440 + -0.054999999701976776f;
              float _4444 = select(_4420, _4423, _4441);
              float _4445 = select(_4421, _4424, _4442);
              float _4446 = select(_4422, _4425, _4443);
              _4448 = _4444;
              _4449 = _4445;
              _4450 = _4446;
            }
          } else {
            _4448 = _4382;
            _4449 = _4383;
            _4450 = _4384;
          }
          float _4451 = cb6_036x * _4448;
          float _4452 = cb6_036x * _4449;
          float _4453 = cb6_036x * _4450;
          float _4455 = _4451 + cb6_036y;
          float _4456 = _4452 + cb6_036y;
          float _4457 = _4453 + cb6_036y;
          float4 _4459 = t0[6u].SampleLevel(s0, float3(_4455, _4456, _4457), 0.0f);
          bool _4463 = (_4361 == 0);
          if (!_4463) {
            bool _4465 = (_4361 == 1);
            if (!_4465) {
              bool _4467 = (_4361 == 2);
              if (_4467) {
                bool _4469 = (_4459.x > 0.1496579945087433f);
                bool _4470 = (_4459.y > 0.1496579945087433f);
                bool _4471 = (_4459.z > 0.1496579945087433f);
                float _4472 = _4459.x + -0.3855369985103607f;
                float _4473 = _4459.y + -0.3855369985103607f;
                float _4474 = _4459.z + -0.3855369985103607f;
                float _4475 = _4472 * 13.438764572143555f;
                float _4476 = _4473 * 13.438764572143555f;
                float _4477 = _4474 * 13.438764572143555f;
                float _4478 = exp2(_4475);
                float _4479 = exp2(_4476);
                float _4480 = exp2(_4477);
                float _4481 = _4478 + -2.0f;
                float _4482 = _4479 + -2.0f;
                float _4483 = _4480 + -2.0f;
                float _4484 = _4481 * 0.17999999225139618f;
                float _4485 = _4482 * 0.17999999225139618f;
                float _4486 = _4483 * 0.17999999225139618f;
                float _4487 = _4459.x + -0.09280899912118912f;
                float _4488 = _4459.y + -0.09280899912118912f;
                float _4489 = _4459.z + -0.09280899912118912f;
                float _4490 = _4487 * 0.1863010972738266f;
                float _4491 = _4488 * 0.1863010972738266f;
                float _4492 = _4489 * 0.1863010972738266f;
                float _4493 = select(_4469, _4484, _4490);
                float _4494 = select(_4470, _4485, _4491);
                float _4495 = select(_4471, _4486, _4492);
                _4525 = _4493;
                _4526 = _4494;
                _4527 = _4495;
              } else {
                _4525 = _4459.x;
                _4526 = _4459.y;
                _4527 = _4459.z;
              }
            } else {
              bool _4497 = (_4459.x <= 0.040449999272823334f);
              bool _4498 = (_4459.y <= 0.040449999272823334f);
              bool _4499 = (_4459.z <= 0.040449999272823334f);
              float _4500 = _4459.x * 0.07739938050508499f;
              float _4501 = _4459.y * 0.07739938050508499f;
              float _4502 = _4459.z * 0.07739938050508499f;
              float _4503 = _4459.x + 0.054999999701976776f;
              float _4504 = _4459.y + 0.054999999701976776f;
              float _4505 = _4459.z + 0.054999999701976776f;
              float _4506 = _4503 * 0.9478673338890076f;
              float _4507 = _4504 * 0.9478673338890076f;
              float _4508 = _4505 * 0.9478673338890076f;
              float _4509 = abs(_4506);
              float _4510 = abs(_4507);
              float _4511 = abs(_4508);
              float _4512 = log2(_4509);
              float _4513 = log2(_4510);
              float _4514 = log2(_4511);
              float _4515 = _4512 * 2.4000000953674316f;
              float _4516 = _4513 * 2.4000000953674316f;
              float _4517 = _4514 * 2.4000000953674316f;
              float _4518 = exp2(_4515);
              float _4519 = exp2(_4516);
              float _4520 = exp2(_4517);
              float _4521 = select(_4497, _4500, _4518);
              float _4522 = select(_4498, _4501, _4519);
              float _4523 = select(_4499, _4502, _4520);
              _4525 = _4521;
              _4526 = _4522;
              _4527 = _4523;
            }
          } else {
            _4525 = _4459.x;
            _4526 = _4459.y;
            _4527 = _4459.z;
          }
          float _4528 = _4525 / _4385;
          float _4529 = _4526 / _4385;
          float _4530 = _4527 / _4385;
          _4532 = _4528;
          _4533 = _4529;
          _4534 = _4530;
        } else {
          _4532 = _3161;
          _4533 = _3162;
          _4534 = _3163;
        }
        float _4537 = cb6_036z * _4532;
        float _4538 = cb6_036z * _4533;
        float _4539 = cb6_036z * _4534;
        float _4540 = _4537 + _4346;
        float _4541 = _4538 + _4347;
        float _4542 = _4539 + _4348;
        _4544 = _4540;
        _4545 = _4541;
        _4546 = _4542;
      } else {
        _4544 = _4346;
        _4545 = _4347;
        _4546 = _4348;
      }
      bool _4549 = ((uint)cb6_038x > (uint)7);
      if (_4549) {
        bool _4553 = (cb6_037x > 0.0f);
        if (_4553) {
          int _4557 = cb6_037w & 15;
          int _4558 = (uint)((int)(cb6_037w)) >> 4;
          int _4559 = _4558 & 15;
          bool _4560 = ((uint)_4557 < (uint)2);
          if (_4560) {
            float _4562 = max(_3161, _3162);
            float _4563 = max(_4562, _3163);
            float _4564 = max(_4563, 9.999999974752427e-07f);
            float _4565 = _4564 * 1.9047620296478271f;
            float _4566 = 5.809524059295654f - _4565;
            float _4567 = _4566 * _4564;
            float _4568 = _4567 + -0.42976200580596924f;
            float _4569 = _4568 * 0.25f;
            float _4570 = 1.0f - _4564;
            float _4571 = abs(_4570);
            bool _4572 = (_4571 < 0.5249999761581421f);
            float _4573 = saturate(_4564);
            float _4574 = select(_4572, _4569, _4573);
            float _4575 = _4574 / _4564;
            float _4576 = _4575 * _3161;
            float _4577 = _4575 * _3162;
            float _4578 = _4575 * _3163;
            _4580 = _4576;
            _4581 = _4577;
            _4582 = _4578;
            _4583 = _4575;
          } else {
            _4580 = _3161;
            _4581 = _3162;
            _4582 = _3163;
            _4583 = 1.0f;
          }
          bool _4584 = (_4557 == 0);
          if (!_4584) {
            bool _4586 = (_4557 == 1);
            if (!_4586) {
              bool _4588 = (_4557 == 2);
              if (_4588) {
                bool _4590 = (_4580 > 0.010591000318527222f);
                bool _4591 = (_4581 > 0.010591000318527222f);
                bool _4592 = (_4582 > 0.010591000318527222f);
                float _4593 = _4580 * 5.555555820465088f;
                float _4594 = _4581 * 5.555555820465088f;
                float _4595 = _4582 * 5.555555820465088f;
                float _4596 = _4593 + 0.052271999418735504f;
                float _4597 = _4594 + 0.052271999418735504f;
                float _4598 = _4595 + 0.052271999418735504f;
                float _4599 = log2(_4596);
                float _4600 = log2(_4597);
                float _4601 = log2(_4598);
                float _4602 = _4599 * 0.07441160827875137f;
                float _4603 = _4600 * 0.07441160827875137f;
                float _4604 = _4601 * 0.07441160827875137f;
                float _4605 = _4602 + 0.3855369985103607f;
                float _4606 = _4603 + 0.3855369985103607f;
                float _4607 = _4604 + 0.3855369985103607f;
                float _4608 = _4580 * 5.367654800415039f;
                float _4609 = _4581 * 5.367654800415039f;
                float _4610 = _4582 * 5.367654800415039f;
                float _4611 = _4608 + 0.09280899912118912f;
                float _4612 = _4609 + 0.09280899912118912f;
                float _4613 = _4610 + 0.09280899912118912f;
                float _4614 = select(_4590, _4605, _4611);
                float _4615 = select(_4591, _4606, _4612);
                float _4616 = select(_4592, _4607, _4613);
                _4646 = _4614;
                _4647 = _4615;
                _4648 = _4616;
              } else {
                _4646 = _4580;
                _4647 = _4581;
                _4648 = _4582;
              }
            } else {
              bool _4618 = (_4580 <= 0.0031308000907301903f);
              bool _4619 = (_4581 <= 0.0031308000907301903f);
              bool _4620 = (_4582 <= 0.0031308000907301903f);
              float _4621 = _4580 * 12.920000076293945f;
              float _4622 = _4581 * 12.920000076293945f;
              float _4623 = _4582 * 12.920000076293945f;
              float _4624 = abs(_4580);
              float _4625 = abs(_4581);
              float _4626 = abs(_4582);
              float _4627 = log2(_4624);
              float _4628 = log2(_4625);
              float _4629 = log2(_4626);
              float _4630 = _4627 * 0.4166666567325592f;
              float _4631 = _4628 * 0.4166666567325592f;
              float _4632 = _4629 * 0.4166666567325592f;
              float _4633 = exp2(_4630);
              float _4634 = exp2(_4631);
              float _4635 = exp2(_4632);
              float _4636 = _4633 * 1.0549999475479126f;
              float _4637 = _4634 * 1.0549999475479126f;
              float _4638 = _4635 * 1.0549999475479126f;
              float _4639 = _4636 + -0.054999999701976776f;
              float _4640 = _4637 + -0.054999999701976776f;
              float _4641 = _4638 + -0.054999999701976776f;
              float _4642 = select(_4618, _4621, _4639);
              float _4643 = select(_4619, _4622, _4640);
              float _4644 = select(_4620, _4623, _4641);
              _4646 = _4642;
              _4647 = _4643;
              _4648 = _4644;
            }
          } else {
            _4646 = _4580;
            _4647 = _4581;
            _4648 = _4582;
          }
          float _4649 = cb6_037x * _4646;
          float _4650 = cb6_037x * _4647;
          float _4651 = cb6_037x * _4648;
          float _4653 = _4649 + cb6_037y;
          float _4654 = _4650 + cb6_037y;
          float _4655 = _4651 + cb6_037y;
          float4 _4657 = t0[7u].SampleLevel(s0, float3(_4653, _4654, _4655), 0.0f);
          bool _4661 = (_4559 == 0);
          if (!_4661) {
            bool _4663 = (_4559 == 1);
            if (!_4663) {
              bool _4665 = (_4559 == 2);
              if (_4665) {
                bool _4667 = (_4657.x > 0.1496579945087433f);
                bool _4668 = (_4657.y > 0.1496579945087433f);
                bool _4669 = (_4657.z > 0.1496579945087433f);
                float _4670 = _4657.x + -0.3855369985103607f;
                float _4671 = _4657.y + -0.3855369985103607f;
                float _4672 = _4657.z + -0.3855369985103607f;
                float _4673 = _4670 * 13.438764572143555f;
                float _4674 = _4671 * 13.438764572143555f;
                float _4675 = _4672 * 13.438764572143555f;
                float _4676 = exp2(_4673);
                float _4677 = exp2(_4674);
                float _4678 = exp2(_4675);
                float _4679 = _4676 + -2.0f;
                float _4680 = _4677 + -2.0f;
                float _4681 = _4678 + -2.0f;
                float _4682 = _4679 * 0.17999999225139618f;
                float _4683 = _4680 * 0.17999999225139618f;
                float _4684 = _4681 * 0.17999999225139618f;
                float _4685 = _4657.x + -0.09280899912118912f;
                float _4686 = _4657.y + -0.09280899912118912f;
                float _4687 = _4657.z + -0.09280899912118912f;
                float _4688 = _4685 * 0.1863010972738266f;
                float _4689 = _4686 * 0.1863010972738266f;
                float _4690 = _4687 * 0.1863010972738266f;
                float _4691 = select(_4667, _4682, _4688);
                float _4692 = select(_4668, _4683, _4689);
                float _4693 = select(_4669, _4684, _4690);
                _4723 = _4691;
                _4724 = _4692;
                _4725 = _4693;
              } else {
                _4723 = _4657.x;
                _4724 = _4657.y;
                _4725 = _4657.z;
              }
            } else {
              bool _4695 = (_4657.x <= 0.040449999272823334f);
              bool _4696 = (_4657.y <= 0.040449999272823334f);
              bool _4697 = (_4657.z <= 0.040449999272823334f);
              float _4698 = _4657.x * 0.07739938050508499f;
              float _4699 = _4657.y * 0.07739938050508499f;
              float _4700 = _4657.z * 0.07739938050508499f;
              float _4701 = _4657.x + 0.054999999701976776f;
              float _4702 = _4657.y + 0.054999999701976776f;
              float _4703 = _4657.z + 0.054999999701976776f;
              float _4704 = _4701 * 0.9478673338890076f;
              float _4705 = _4702 * 0.9478673338890076f;
              float _4706 = _4703 * 0.9478673338890076f;
              float _4707 = abs(_4704);
              float _4708 = abs(_4705);
              float _4709 = abs(_4706);
              float _4710 = log2(_4707);
              float _4711 = log2(_4708);
              float _4712 = log2(_4709);
              float _4713 = _4710 * 2.4000000953674316f;
              float _4714 = _4711 * 2.4000000953674316f;
              float _4715 = _4712 * 2.4000000953674316f;
              float _4716 = exp2(_4713);
              float _4717 = exp2(_4714);
              float _4718 = exp2(_4715);
              float _4719 = select(_4695, _4698, _4716);
              float _4720 = select(_4696, _4699, _4717);
              float _4721 = select(_4697, _4700, _4718);
              _4723 = _4719;
              _4724 = _4720;
              _4725 = _4721;
            }
          } else {
            _4723 = _4657.x;
            _4724 = _4657.y;
            _4725 = _4657.z;
          }
          float _4726 = _4723 / _4583;
          float _4727 = _4724 / _4583;
          float _4728 = _4725 / _4583;
          _4730 = _4726;
          _4731 = _4727;
          _4732 = _4728;
        } else {
          _4730 = _3161;
          _4731 = _3162;
          _4732 = _3163;
        }
        float _4735 = cb6_037z * _4730;
        float _4736 = cb6_037z * _4731;
        float _4737 = cb6_037z * _4732;
        float _4738 = _4735 + _4544;
        float _4739 = _4736 + _4545;
        float _4740 = _4737 + _4546;
        _4742 = _4738;
        _4743 = _4739;
        _4744 = _4740;
      } else {
        _4742 = _4544;
        _4743 = _4545;
        _4744 = _4546;
      }
    } else {
      _4742 = _3161;
      _4743 = _3162;
      _4744 = _3163;
    }
  } else {
    _4742 = _3161;
    _4743 = _3162;
    _4744 = _3163;
  }
  bool _4747 = (cb6_039y == 0);
  bool _4749 = (cb6_039w == 1);
  bool _4750 = _4747 && _4749;
  if (_4750) {
    float _4752 = _4742 * 0.6274020075798035f;
    float _4753 = mad(0.3292919993400574f, _4743, _4752);
    float _4754 = mad(0.04330600053071976f, _4744, _4753);
    float _4755 = _4742 * 0.06909500062465668f;
    float _4756 = mad(0.919543981552124f, _4743, _4755);
    float _4757 = mad(0.011359999887645245f, _4744, _4756);
    float _4758 = _4742 * 0.016394000500440598f;
    float _4759 = mad(0.08802799880504608f, _4743, _4758);
    float _4760 = mad(0.8955780267715454f, _4744, _4759);
    _4762 = _4754;
    _4763 = _4757;
    _4764 = _4760;
  } else {
    _4762 = _4742;
    _4763 = _4743;
    _4764 = _4744;
  }
  int _4765 = asint(_4762);
  int _4766 = asint(_4763);
  int _4767 = asint(_4764);
  uint _4768 = _4765 + 65536u;
  uint _4769 = _4766 + 65536u;
  uint _4770 = _4767 + 131072u;
  float _4771 = asfloat(_4768);
  float _4772 = asfloat(_4769);
  float _4773 = asfloat(_4770);
  u0[int3((uint)(SV_DispatchThreadID.x), (uint)(SV_DispatchThreadID.y), (uint)(SV_DispatchThreadID.z))] = float4(_4771, _4772, _4773, 0.0f);
}
