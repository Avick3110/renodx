/*
 * Cyberpunk 2077 binds RenoDX settings as a root CBV (b14, space0) appended to D3D12 root signatures.
 *
 * Since game version 2.5, appending it to the DXR local root signature crashes in DispatchRays
 * (ray-traced global shadows). Leaving that layout untouched keeps every ray-tracing pipeline working,
 * while injection into the global compute and graphics root signatures stays stable.
 *
 * The filter is negative: only known-bad layouts are skipped, so layouts of earlier game versions
 * keep upstream behaviour.
 */

#pragma once

#include <cstdint>
#include <span>

#include <include/reshade.hpp>

namespace cp2077::pipeline_layouts {

using DescriptorType = reshade::api::descriptor_type;
using PipelineLayoutParam = reshade::api::pipeline_layout_param;
using PipelineLayoutParamType = reshade::api::pipeline_layout_param_type;

// Returns why the layout must not be injected, or nullptr to inject.
// Called from both create and init with the same rule so a skipped layout is never tracked as injected.
inline const char* GetInjectionSkipReason(std::span<const PipelineLayoutParam> params) {
  for (const auto& param : params) {
    switch (param.type) {
      case PipelineLayoutParamType::push_descriptors:
        if (param.push_descriptors.type == DescriptorType::acceleration_structure) return "acceleration structure";
        break;

      case PipelineLayoutParamType::descriptor_table:
      case PipelineLayoutParamType::push_descriptors_with_ranges:
        for (uint32_t i = 0; i < param.descriptor_table.count; ++i) {
          if (param.descriptor_table.ranges[i].type == DescriptorType::acceleration_structure) return "acceleration structure";
        }
        break;

      // Ranges with static samplers have a larger stride, so they are read through their own member.
      case PipelineLayoutParamType::descriptor_table_with_static_samplers:
      case PipelineLayoutParamType::push_descriptors_with_static_samplers:
        for (uint32_t i = 0; i < param.descriptor_table_with_static_samplers.count; ++i) {
          if (param.descriptor_table_with_static_samplers.ranges[i].type == DescriptorType::acceleration_structure) {
            return "acceleration structure";
          }
        }
        break;

      default:
        break;
    }
  }

  // ReShade does not expose D3D12_ROOT_SIGNATURE_FLAG_LOCAL_ROOT_SIGNATURE, so the local root signature
  // is matched by its shape: two root SRV buffers and four root constants, all in register space 200.
  constexpr uint32_t LOCAL_ROOT_REGISTER_SPACE = 200u;
  const auto is_local_root_buffer_srv = [](const PipelineLayoutParam& param, uint32_t register_index) {
    return param.type == PipelineLayoutParamType::push_descriptors
           && param.push_descriptors.type == DescriptorType::buffer_shader_resource_view
           && param.push_descriptors.dx_register_index == register_index
           && param.push_descriptors.dx_register_space == LOCAL_ROOT_REGISTER_SPACE
           && param.push_descriptors.count == 1u;
  };
  if (params.size() == 3u
      && is_local_root_buffer_srv(params[0], 0u)
      && is_local_root_buffer_srv(params[1], 1u)
      && params[2].type == PipelineLayoutParamType::push_constants
      && params[2].push_constants.dx_register_index == 0u
      && params[2].push_constants.dx_register_space == LOCAL_ROOT_REGISTER_SPACE
      && params[2].push_constants.count == 4u) {
    return "DXR local root signature";
  }

  return nullptr;
}

}  // namespace cp2077::pipeline_layouts
