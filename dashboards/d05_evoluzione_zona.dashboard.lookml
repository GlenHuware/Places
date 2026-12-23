- dashboard: d05_evoluzione_zona
  title: "5. Evoluzione della zona"
  description: "Il quartiere cresce o si svuota?"
  layout: newspaper
  preferred_viewer: dashboards-next
  crossfilter_enabled: true
  filters:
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
  elements:
  - name: "t0"
    type: "text"
    title_text: ""
    body_text: "**Il quartiere cresce o si svuota?** Places Insights dal vivo, 36 rilevazioni mensili entro 1 km dal negozio.\n\nIl totale italiano cresce anche perché migliora la copertura del dato. Per questo guardiamo la zona **rispetto alla media nazionale**: sopra 100 cresce più dell'Italia, sotto 100 meno."
    row: 0
    col: 0
    width: 24
    height: 3
  - name: "Zona rispetto all'Italia, dicembre 2026"
    title: "Zona rispetto all'Italia, dicembre 2026"
    model: "voltaria_demo"
    explore: "places_evoluzione"
    type: "single_value"
    fields: ["places_evoluzione.indice_relativo_finale"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Negozio": "negozi.nome", "Formato": "negozi.formato", "Regione": "negozi.regione"}
    row: 3
    col: 0
    width: 8
    height: 3
  - name: "Concorrenti in zona, dicembre 2026"
    title: "Concorrenti in zona, dicembre 2026"
    model: "voltaria_demo"
    explore: "places_evoluzione"
    type: "single_value"
    fields: ["places_evoluzione.concorrenti_zona"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    filters: {"places_evoluzione.rilevazione_month": "2026-12"}
    listen: {"Negozio": "negozi.nome", "Formato": "negozi.formato", "Regione": "negozi.regione"}
    row: 3
    col: 8
    width: 8
    height: 3
  - name: "Luoghi chiusi definitivamente"
    title: "Luoghi chiusi definitivamente"
    model: "voltaria_demo"
    explore: "places_evoluzione"
    type: "single_value"
    fields: ["places_evoluzione.quota_chiusi"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    filters: {"places_evoluzione.rilevazione_month": "2026-12"}
    note_state: "collapsed"
    note_display: "hover"
    note_text: "Quota accumulata nel tempo sul totale di attivi e chiusi"
    listen: {"Negozio": "negozi.nome", "Formato": "negozi.formato", "Regione": "negozi.regione"}
    row: 3
    col: 16
    width: 8
    height: 3
  - name: "Zona contro Italia (gennaio 2024 = 100)"
    title: "Zona contro Italia (gennaio 2024 = 100)"
    model: "voltaria_demo"
    explore: "places_evoluzione"
    type: "looker_line"
    fields: ["places_evoluzione.rilevazione_month", "places_evoluzione.indice_zona", "places_evoluzione.indice_italia"]
    sorts: ["places_evoluzione.rilevazione_month"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    series_colors: {"places_evoluzione.indice_zona": "#257de0", "places_evoluzione.indice_italia": "#9aa3ad"}
    point_style: "none"
    y_axis_zero: false
    listen: {"Negozio": "negozi.nome", "Formato": "negozi.formato", "Regione": "negozi.regione"}
    row: 6
    col: 0
    width: 12
    height: 9
  - name: "Indice rispetto all'Italia, per formato"
    title: "Indice rispetto all'Italia, per formato"
    model: "voltaria_demo"
    explore: "places_evoluzione"
    type: "looker_line"
    fields: ["places_evoluzione.rilevazione_month", "negozi.formato", "places_evoluzione.indice_relativo"]
    pivots: ["negozi.formato"]
    sorts: ["places_evoluzione.rilevazione_month", "negozi.formato"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    point_style: "none"
    colors: ["#257de0", "#f47230", "#00b894"]
    y_axis_zero: false
    listen: {"Negozio": "negozi.nome", "Formato": "negozi.formato", "Regione": "negozi.regione"}
    row: 6
    col: 12
    width: 12
    height: 9
  - name: "Concorrenti in zona"
    title: "Concorrenti in zona"
    model: "voltaria_demo"
    explore: "places_evoluzione"
    type: "looker_line"
    fields: ["places_evoluzione.rilevazione_month", "places_evoluzione.concorrenti_zona"]
    sorts: ["places_evoluzione.rilevazione_month"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    series_colors: {"places_evoluzione.concorrenti_zona": "#f47230"}
    point_style: "none"
    note_state: "collapsed"
    note_display: "hover"
    note_text: "Negozi di elettronica entro 1 km, media per negozio"
    listen: {"Negozio": "negozi.nome", "Formato": "negozi.formato", "Regione": "negozi.regione"}
    row: 15
    col: 0
    width: 12
    height: 8
  - name: "Zone in crescita e in calo"
    title: "Zone in crescita e in calo"
    model: "voltaria_demo"
    explore: "places_evoluzione"
    type: "looker_grid"
    fields: ["negozi.nome", "negozi.formato", "places_evoluzione.indice_relativo_finale"]
    sorts: ["places_evoluzione.indice_relativo_finale desc"]
    limit: 120
    show_view_names: false
    show_row_numbers: false
    truncate_text: false
    size_to_fit: true
    table_theme: "white"
    limit_displayed_rows: false
    header_font_size: "12"
    rows_font_size: "12"
    enable_conditional_formatting: false
    series_cell_visualizations: {"places_evoluzione.indice_relativo_finale": {"is_active": true, "palette": {"palette_id": "custom", "custom_colors": ["#cfe2f9", "#257de0"]}}}
    listen: {"Negozio": "negozi.nome", "Formato": "negozi.formato", "Regione": "negozi.regione"}
    row: 15
    col: 12
    width: 12
    height: 8
