// Cyberpunk 2077 2.5: upscaler, vanilla 1:1 baseline (no RenoDX changes).
// 0x3CE96EB3 cs_6_0, decompiled from the game bytecode with RenoDX decomp.exe;
// original bytecode and raw decompiler output live outside src/ in tmp/cp2077/original/ (0x3CE96EB3.cs.cso, 0x3CE96EB3.cs_6_0.hlsl).
// Decompiler fixes: none needed.

Texture2D<float4> t0 : register(t0);

RWTexture2D<float4> u0 : register(u0);

cbuffer cb6 : register(b6) {
  int4 COM_000 : packoffset(c000.x);
  float2 COM_016 : packoffset(c001.x);
};

SamplerState s11 : register(s11);

[numthreads(64, 1, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  int _8 = (uint)(SV_GroupThreadID.x) >> 1;
  int _9 = _8 & 7;
  int _10 = (uint)(SV_GroupThreadID.x) >> 3;
  int _11 = (uint)(SV_GroupThreadID.x) & 1;
  int _12 = _10 & 6;
  int _13 = _12 | _11;
  uint _14 = (uint)(SV_GroupID.x) << 3;
  uint _15 = (uint)(SV_GroupID.y) << 3;
  int _16 = _9 | _14;
  int _17 = _13 | _15;
  uint _20 = _17 + -1u;
  float _21 = float((int)(_16));
  float _22 = float((int)(_20));
  float _23 = _21 + 0.5f;
  float _24 = _22 + 0.5f;
  float _28 = _23 * COM_016.x;
  float _29 = _24 * COM_016.y;
  float4 _30 = t0.SampleLevel(s11, float2(_28, _29), 0.0f);
  uint _34 = _16 + -1u;
  float _35 = float((int)(_34));
  float _36 = float((int)(_17));
  float _37 = _35 + 0.5f;
  float _38 = _36 + 0.5f;
  float _39 = COM_016.x * _37;
  float _40 = COM_016.y * _38;
  float4 _41 = t0.SampleLevel(s11, float2(_39, _40), 0.0f);
  float4 _45 = t0.SampleLevel(s11, float2(_28, _40), 0.0f);
  uint _49 = _16 + 1u;
  float _50 = float((int)(_49));
  float _51 = _50 + 0.5f;
  float _52 = COM_016.x * _51;
  float4 _53 = t0.SampleLevel(s11, float2(_52, _40), 0.0f);
  uint _57 = _17 + 1u;
  float _58 = float((int)(_57));
  float _59 = _58 + 0.5f;
  float _60 = COM_016.y * _59;
  float4 _61 = t0.SampleLevel(s11, float2(_28, _60), 0.0f);
  float _65 = max(0.0f, _30.x);
  float _66 = sqrt(_65);
  float _67 = max(0.0f, _30.y);
  float _68 = sqrt(_67);
  float _69 = max(0.0f, _30.z);
  float _70 = sqrt(_69);
  float _71 = max(0.0f, _41.x);
  float _72 = sqrt(_71);
  float _73 = max(0.0f, _41.y);
  float _74 = sqrt(_73);
  float _75 = max(0.0f, _41.z);
  float _76 = sqrt(_75);
  float _77 = max(0.0f, _45.x);
  float _78 = sqrt(_77);
  float _79 = max(0.0f, _45.y);
  float _80 = sqrt(_79);
  float _81 = max(0.0f, _45.z);
  float _82 = sqrt(_81);
  float _83 = max(0.0f, _53.x);
  float _84 = sqrt(_83);
  float _85 = max(0.0f, _53.y);
  float _86 = sqrt(_85);
  float _87 = max(0.0f, _53.z);
  float _88 = sqrt(_87);
  float _89 = max(0.0f, _61.x);
  float _90 = sqrt(_89);
  float _91 = max(0.0f, _61.y);
  float _92 = sqrt(_91);
  float _93 = max(0.0f, _61.z);
  float _94 = sqrt(_93);
  float _95 = min(_72, _84);
  float _96 = min(_66, _95);
  float _97 = min(_96, _90);
  float _98 = min(_74, _86);
  float _99 = min(_68, _98);
  float _100 = min(_99, _92);
  float _101 = min(_76, _88);
  float _102 = min(_70, _101);
  float _103 = min(_102, _94);
  float _104 = max(_72, _84);
  float _105 = max(_66, _104);
  float _106 = max(_105, _90);
  float _107 = max(_74, _86);
  float _108 = max(_68, _107);
  float _109 = max(_108, _92);
  float _110 = max(_76, _88);
  float _111 = max(_70, _110);
  float _112 = max(_111, _94);
  float _113 = 0.25f / _106;
  float _114 = 0.25f / _109;
  float _115 = 0.25f / _112;
  float _116 = 1.0f - _106;
  float _117 = _97 * 4.0f;
  float _118 = _117 + -4.0f;
  float _119 = 1.0f / _118;
  float _120 = _119 * _116;
  float _121 = 1.0f - _109;
  float _122 = _100 * 4.0f;
  float _123 = _122 + -4.0f;
  float _124 = 1.0f / _123;
  float _125 = _124 * _121;
  float _126 = 1.0f - _112;
  float _127 = _103 * 4.0f;
  float _128 = _127 + -4.0f;
  float _129 = 1.0f / _128;
  float _130 = _129 * _126;
  float _131 = _97 * _113;
  float _132 = -0.0f - _131;
  float _133 = max(_132, _120);
  float _134 = _100 * _114;
  float _135 = -0.0f - _134;
  float _136 = max(_135, _125);
  float _137 = _103 * _115;
  float _138 = -0.0f - _137;
  float _139 = max(_138, _130);
  float _140 = max(_136, _139);
  float _141 = max(_133, _140);
  float _142 = min(_141, 0.0f);
  float _143 = max(-0.1875f, _142);
  float _144 = asfloat(COM_000.x);
  float _145 = _143 * _144;
  float _146 = _145 * 4.0f;
  float _147 = _146 + 1.0f;
  int _148 = asint(_147);
  uint _149 = 2129764351u - _148;
  float _150 = asfloat(_149);
  float _151 = _150 * _147;
  float _152 = 2.0f - _151;
  float _153 = _152 * _150;
  float _154 = _72 + _66;
  float _155 = _154 + _84;
  float _156 = _155 + _90;
  float _157 = _145 * _156;
  float _158 = _157 + _78;
  float _159 = _153 * _158;
  float _160 = _74 + _68;
  float _161 = _160 + _86;
  float _162 = _161 + _92;
  float _163 = _145 * _162;
  float _164 = _163 + _80;
  float _165 = _153 * _164;
  float _166 = _76 + _70;
  float _167 = _166 + _88;
  float _168 = _167 + _94;
  float _169 = _145 * _168;
  float _170 = _169 + _82;
  float _171 = _153 * _170;
  float _172 = _159 * _159;
  float _173 = _165 * _165;
  float _174 = _171 * _171;
  u0[int2(_16, _17)] = float4(_172, _173, _174, 1.0f);
}
