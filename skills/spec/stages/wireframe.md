# Wireframe

An optional sketch of a screen, in one HTML file next to the design. Make one only when the user asks, or says yes to the offer in [create-spec.md](create-spec.md). Offer it at most once per spec, never for a bug fix, and never for a change of text only.

The sketch helps people talk about the layout. It decides nothing: the design's own text does. No check may depend on it.

1. Read [assets/chalk/VOCAB.md](../assets/chalk/VOCAB.md).
2. Write `<slug>.wire.html` in the spec folder, as a complete HTML page. Load the style with exactly this tag. The version must match [assets/chalk/VERSION](../assets/chalk/VERSION).

   ```html
   <link rel="stylesheet" href="https://unpkg.com/chalk-css@0.2.0/chalk.css" integrity="sha384-0rtr3sUjrpEMLErOSH07rSo1dxUGj99JNSNBnCX4fNqIFc+ObijROJ8mLss+zq3o" crossorigin="anonymous">
   ```

3. Use only the `wf-*` classes from that list, in black and white. Inline style is for `width` and `min-height` only. Write no other CSS.
4. Show the normal, empty and error states side by side. Draw only what the design has settled.
5. Link to the file from **How it works** in the design. Do not paste the HTML into it.
