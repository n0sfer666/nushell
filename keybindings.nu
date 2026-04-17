{
  name: ctrl_c
  mode: [vi_normal]
  modifiers: [control]
  keycode: char_c
  event: { ctrl_c: true }
}

{
  name: "jj_escape"
  modifier: none
  keycode: char_j
  mode: [vi_insert]
  event: {
    UntilFound: [
      { keycode: char_j, modifier: none, event: { Esc } }
    ]
  }
}
