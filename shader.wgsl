struct OurVertexShaderOutput {
  @builtin(position) position: vec4f,
  @location(0) color: vec4f,
};

@vertex fn vs(
  @builtin(vertex_index) vertexIndex : u32
) -> OurVertexShaderOutput {
  let pos = array(
    vec2f( 0.3, 0.0),  // top center
    vec2f( 0.0,-0.7),  // bottom left
    vec2f( 0.0, 0.7),   // bottom right
    vec2f(-0.3, 0.0),  // top center
    vec2f( 0.0,-0.7),  // bottom left
    vec2f( 0.0, 0.7),   // bottom right
  );

  let color = array<vec4f, 6>(
    vec4f(1, 0, 0, 1),
    vec4f(0, 1, 0, 1),
    vec4f(0, 0, 1, 1),
    vec4f(0.4, 0.4, 0.4, 1),
    vec4f(1, 1, 1, 1),
    vec4f(0.6, 0.6, 0.6, 1),
  );

  var vs_output: OurVertexShaderOutput;
  vs_output.position = vec4f(pos[vertexIndex], 0.0, 1.0);
  vs_output.color = color[vertexIndex];

  return vs_output;
}

@fragment fn fs(fs_input: OurVertexShaderOutput) -> @location(0) vec4f {
  let grid = vec2u(fs_input.position.xy) * 2;
  let checker = (grid.x * grid.y / 2) % 200 < 150;

  return select(fs_input.color, vec4f(1, fs_input.color.y, fs_input.color.x, 1), checker);

}

