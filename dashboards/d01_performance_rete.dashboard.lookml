- dashboard: d01_performance_rete
  title: "1. Performance della rete"
  description: "Chi va bene e chi no?"
  layout: newspaper
  preferred_viewer: dashboards-next
  crossfilter_enabled: true
  filters:
  - name: "Periodo"
    title: "Periodo"
    type: field_filter
    default_value: "2025/12/01 to 2026/12/01"
    allow_multiple_values: false
    required: false
    model: voltaria_demo
    explore: performance
    field: performance.data_date
    ui_config:
      type: advanced
      display: popover
  - name: "Formato"
    title: "Formato"
    type: field_filter
    default_value: ""
    allow_multiple_values: true
    required: false
    model: voltaria_demo
    explore: negozi
    field: negozi.formato
    ui_config:
      type: tag_list
      display: popover
  - name: "Regione"
    title: "Regione"
    type: field_filter
    default_value: ""
    allow_multiple_values: true
    required: false
    model: voltaria_demo
    explore: negozi
    field: negozi.regione
    ui_config:
      type: tag_list
      display: popover
  - name: "Negozio"
    title: "Negozio"
    type: field_filter
    default_value: ""
    allow_multiple_values: true
    required: false
    model: voltaria_demo
    explore: negozi
    field: negozi.nome
    ui_config:
      type: tag_list
      display: popover
  elements:
  - name: "t0"
    type: "text"
    title_text: ""
    body_text: "**Chi va bene e chi no?** Vendite, ingressi, target e ordini sono **dati sintetici** di una catena di fantasia. Le vendite al mq sono riportate a un anno."
    row: 0
    col: 0
    width: 24
    height: 2
  - name: "Ricavi"
    title: "Ricavi"
    model: "voltaria_demo"
    explore: "performance"
    type: "single_value"
    fields: ["performance.ricavi"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Periodo": "performance.data_date", "Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 2
    col: 0
    width: 4
    height: 3
  - name: "Crescita sui 12 mesi prima"
    title: "Crescita sui 12 mesi prima"
    model: "voltaria_demo"
    explore: "performance"
    type: "single_value"
    fields: ["performance.crescita_ricavi"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    note_state: "collapsed"
    note_display: "hover"
    note_text: "Ultimi 12 mesi contro i 12 precedenti: non segue il filtro Periodo"
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 2
    col: 4
    width: 4
    height: 3
  - name: "Vendite al mq"
    title: "Vendite al mq"
    model: "voltaria_demo"
    explore: "performance"
    type: "single_value"
    fields: ["performance.vendite_mq"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Periodo": "performance.data_date", "Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 2
    col: 8
    width: 4
    height: 3
  - name: "Margine"
    title: "Margine"
    model: "voltaria_demo"
    explore: "performance"
    type: "single_value"
    fields: ["performance.margine_pct"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Periodo": "performance.data_date", "Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 2
    col: 12
    width: 4
    height: 3
  - name: "Conversione"
    title: "Conversione"
    model: "voltaria_demo"
    explore: "performance"
    type: "single_value"
    fields: ["performance.conversione"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Periodo": "performance.data_date", "Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 2
    col: 16
    width: 4
    height: 3
  - name: "Ricavi su target"
    title: "Ricavi su target"
    model: "voltaria_demo"
    explore: "performance"
    type: "single_value"
    fields: ["performance.ricavi_su_target"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Periodo": "performance.data_date", "Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 2
    col: 20
    width: 4
    height: 3
  - name: "Ricavi mensili: ultimo anno contro il precedente"
    title: "Ricavi mensili: ultimo anno contro il precedente"
    model: "voltaria_demo"
    explore: "performance"
    type: "looker_line"
    fields: ["performance.mese_confronto", "performance.anno_demo", "performance.ricavi"]
    pivots: ["performance.anno_demo"]
    sorts: ["performance.mese_confronto", "performance.anno_demo"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    series_colors: {"Ultimi 12 mesi - performance.ricavi": "#257de0", "12 mesi precedenti - performance.ricavi": "#9aa3ad", "Ultimi 12 mesi": "#257de0", "12 mesi precedenti": "#9aa3ad"}
    point_style: "none"
    legend_position: "center"
    note_state: "collapsed"
    note_display: "hover"
    note_text: "Non segue il filtro Periodo"
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 5
    col: 0
    width: 14
    height: 8
  - name: "Vendite al mq per formato"
    title: "Vendite al mq per formato"
    model: "voltaria_demo"
    explore: "performance"
    type: "looker_bar"
    fields: ["negozi.formato", "performance.vendite_mq"]
    sorts: ["performance.vendite_mq desc"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    series_colors: {"performance.vendite_mq": "#257de0"}
    show_value_labels: true
    legend_position: "center"
    hide_legend: true
    listen: {"Periodo": "performance.data_date", "Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 5
    col: 14
    width: 10
    height: 8
  - name: "Mappa: vendite al mq reali"
    title: "Mappa: vendite al mq reali"
    model: "voltaria_demo"
    explore: "negozi"
    type: "looker_google_map"
    fields: ["negozi.posizione_mappa", "negozi.nome", "negozi.vendite_mq_reali"]
    sorts: ["negozi.vendite_mq_reali desc"]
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
    map_value_colors: ["#b9d4f5", "#0c3f7d"]
    show_legend: true
    show_view_names: false
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 13
    col: 0
    width: 12
    height: 11
  - name: "Classifica dei negozi"
    title: "Classifica dei negozi"
    model: "voltaria_demo"
    explore: "performance"
    type: "looker_grid"
    fields: ["negozi.nome", "negozi.formato", "performance.ricavi", "performance.vendite_mq", "performance.margine_pct", "performance.conversione", "performance.scontrino_medio", "performance.ricavi_su_target"]
    sorts: ["performance.vendite_mq desc"]
    limit: 150
    show_view_names: false
    show_row_numbers: false
    truncate_text: false
    size_to_fit: true
    table_theme: "white"
    limit_displayed_rows: false
    header_font_size: "12"
    rows_font_size: "12"
    enable_conditional_formatting: false
    series_cell_visualizations: {"performance.vendite_mq": {"is_active": true, "palette": {"palette_id": "custom", "custom_colors": ["#cfe2f9", "#257de0"]}}}
    listen: {"Periodo": "performance.data_date", "Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 13
    col: 12
    width: 12
    height: 11
  - name: "Ricavi per categoria"
    title: "Ricavi per categoria"
    model: "voltaria_demo"
    explore: "performance"
    type: "looker_bar"
    fields: ["categorie.categoria", "performance.ricavi"]
    filters: {"categorie.categoria": "-NULL"}
    sorts: ["performance.ricavi desc"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    series_colors: {"performance.ricavi": "#257de0"}
    show_value_labels: true
    listen: {"Periodo": "performance.data_date", "Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 24
    col: 0
    width: 12
    height: 8
  - name: "Margine % per categoria"
    title: "Margine % per categoria"
    model: "voltaria_demo"
    explore: "performance"
    type: "looker_bar"
    fields: ["categorie.categoria", "performance.margine_pct"]
    filters: {"categorie.categoria": "-NULL"}
    sorts: ["performance.margine_pct desc"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    series_colors: {"performance.margine_pct": "#00b894"}
    show_value_labels: true
    listen: {"Periodo": "performance.data_date", "Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 24
    col: 12
    width: 12
    height: 8
