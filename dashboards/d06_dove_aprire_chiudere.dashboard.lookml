- dashboard: d06_dove_aprire_chiudere
  title: "6. Dove aprire o chiudere"
  description: "Dove investo?"
  layout: newspaper
  preferred_viewer: dashboards-next
  crossfilter_enabled: true
  filters:
  - name: "Regione zona"
    title: "Regione zona"
    type: field_filter
    default_value: ""
    allow_multiple_values: true
    required: false
    model: voltaria_demo
    explore: zone_apertura
    field: zone_apertura.regione
    ui_config:
      type: tag_list
      display: popover
  - name: "Formato consigliato"
    title: "Formato consigliato"
    type: field_filter
    default_value: ""
    allow_multiple_values: true
    required: false
    model: voltaria_demo
    explore: zone_apertura
    field: zone_apertura.formato_consigliato
    ui_config:
      type: tag_list
      display: popover
  - name: "Distanza minima (km)"
    title: "Distanza minima (km)"
    type: field_filter
    default_value: ">=5"
    allow_multiple_values: false
    required: false
    model: voltaria_demo
    explore: zone_apertura
    field: zone_apertura.km_negozio_vicino
    ui_config:
      type: advanced
      display: popover
  elements:
  - name: "t0"
    type: "text"
    title_text: ""
    body_text: "**Dove investo?** Punteggio 100 = una zona nella media del formato. È ridotto se c'è già un negozio Voltaria vicino. Il modello usa Overture; le colonne \"Places\" verificano dal vivo le stesse zone.\n\nVendite, ingressi, target e ordini sono **dati sintetici** di una catena di fantasia. I punteggi illustrano il metodo: non sono consigli reali di investimento."
    row: 0
    col: 0
    width: 24
    height: 3
  - name: "Mappa delle zone candidate"
    title: "Mappa delle zone candidate"
    model: "voltaria_demo"
    explore: "zone_apertura"
    type: "looker_google_map"
    fields: ["zone_apertura.posizione_mappa", "zone_apertura.zona", "zone_apertura.punteggio"]
    sorts: ["zone_apertura.punteggio desc"]
    limit: 500
    map_plot_mode: "points"
    heatmap_gridlines: false
    map_tile_provider: "light"
    map_position: "custom"
    map_latitude: 42.2
    map_longitude: 12.6
    map_zoom: 6
    map_marker_type: "circle"
    map_marker_icon_name: "default"
    map_marker_radius_mode: "fixed"
    map_marker_units: "pixels"
    map_marker_radius_fixed: 7
    map_marker_color_mode: "value"
    map_value_colors: ["#c5ede3", "#00624f"]
    show_legend: true
    show_view_names: false
    listen: {"Regione zona": "zone_apertura.regione", "Formato consigliato": "zone_apertura.formato_consigliato", "Distanza minima (km)": "zone_apertura.km_negozio_vicino"}
    row: 3
    col: 0
    width: 12
    height: 12
  - name: "Le 20 zone migliori"
    title: "Le 20 zone migliori"
    model: "voltaria_demo"
    explore: "zone_apertura"
    type: "looker_grid"
    fields: ["zone_apertura.zona", "zone_apertura.formato_consigliato", "zone_apertura.punteggio", "zone_apertura.vendite_mq_attese", "zone_apertura.distanza", "zone_apertura.concorrenti", "places_zone.pl_concorrenti", "places_zone.pl_luoghi", "zone_apertura.ricavi_online"]
    sorts: ["zone_apertura.punteggio desc"]
    limit: 20
    show_view_names: false
    show_row_numbers: false
    truncate_text: false
    size_to_fit: true
    table_theme: "white"
    limit_displayed_rows: false
    header_font_size: "12"
    rows_font_size: "12"
    enable_conditional_formatting: false
    listen: {"Regione zona": "zone_apertura.regione", "Formato consigliato": "zone_apertura.formato_consigliato", "Distanza minima (km)": "zone_apertura.km_negozio_vicino"}
    row: 3
    col: 12
    width: 12
    height: 12
  - name: "Cosa fare con i negozi attuali"
    title: "Cosa fare con i negozi attuali"
    model: "voltaria_demo"
    explore: "negozi"
    type: "looker_bar"
    fields: ["negozi.indicazione", "negozi.numero_negozi"]
    sorts: ["negozi.indicazione"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    series_colors: {"negozi.numero_negozi": "#257de0"}
    show_value_labels: true
    note_state: "collapsed"
    note_display: "hover"
    note_text: "I filtri in alto valgono solo per le zone candidate"
    listen: {}
    row: 15
    col: 0
    width: 10
    height: 8
  - name: "Da rivedere: gestione, spostamento o chiusura"
    title: "Da rivedere: gestione, spostamento o chiusura"
    model: "voltaria_demo"
    explore: "negozi"
    type: "looker_grid"
    fields: ["negozi.nome", "negozi.indicazione", "negozi.vendite_mq_reali", "negozi.scostamento_pct", "negozi.forza_zona"]
    filters: {"negozi.sotto_attese": "yes"}
    sorts: ["negozi.scostamento_pct"]
    show_view_names: false
    show_row_numbers: false
    truncate_text: false
    size_to_fit: true
    table_theme: "white"
    limit_displayed_rows: false
    header_font_size: "12"
    rows_font_size: "12"
    enable_conditional_formatting: false
    listen: {}
    row: 15
    col: 10
    width: 14
    height: 8
  - name: "Negozi della catena troppo vicini tra loro (meno di 1,5 km)"
    title: "Negozi della catena troppo vicini tra loro (meno di 1,5 km)"
    model: "voltaria_demo"
    explore: "negozi"
    type: "looker_grid"
    fields: ["negozi.nome", "negozi.negozio_catena_vicino", "negozi.distanza_minima", "negozi.vendite_mq_reali", "negozi.scostamento_pct"]
    filters: {"negozi.sovrapposto": "yes"}
    sorts: ["negozi.distanza_minima"]
    show_view_names: false
    show_row_numbers: false
    truncate_text: false
    size_to_fit: true
    table_theme: "white"
    limit_displayed_rows: false
    header_font_size: "12"
    rows_font_size: "12"
    enable_conditional_formatting: false
    listen: {}
    row: 23
    col: 0
    width: 24
    height: 7
