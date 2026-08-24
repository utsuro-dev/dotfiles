return {
  {
    "sphamba/smear-cursor.nvim",
    opts = {
      -- Colore del cursore "fantasma"
      cursor_color = "#ebdbb2", 
      -- Quanto la scia deve essere "elastica" (0.1 - 1.0)
      stiffness = 0.6,
      -- Quanto tempo impiega la coda a sparire
      trailing_stiffness = 0.3,
      -- Distanza minima per attivare l'animazione (0 per averla sempre)
      distance_stop_animating = 0.1,
    },
  }
}