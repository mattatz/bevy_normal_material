import bevy_pbr::render::forward_io::VertexOutput;

struct NormalMaterial {
    opacity: f32,
    // WebGL2 structs must be 16 byte aligned.
    @if(SIXTEEN_BYTE_ALIGNMENT)
    _webgl2_padding: vec3<f32>,
};

@group(constants::MATERIAL_BIND_GROUP) @binding(0)
var<uniform> material: NormalMaterial;

@fragment
fn fragment(
    mesh: VertexOutput,
    @builtin(front_facing) is_front: bool
) -> @location(0) vec4<f32> {
    var normal = select(-mesh.world_normal, mesh.world_normal, is_front);
    var nn = (normal + 1.0) * 0.5;
    return vec4(nn, material.opacity);
}
