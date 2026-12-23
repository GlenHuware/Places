- dashboard: d02_perche_va_cosi
  title: "2. Perché va così"
  description: "Quanto conta la zona?"
  layout: newspaper
  preferred_viewer: dashboards-next
  crossfilter_enabled: true
  filters:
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
    body_text: "**Quanto conta la zona?** Il modello stima le vendite al mq che ogni negozio dovrebbe fare in base a zona, formato e superficie. Lo scostamento è ciò che la zona non spiega, per esempio la gestione.\n\nVendite, ingressi, target e ordini sono **dati sintetici** di una catena di fantasia. **Le relazioni le abbiamo inserite noi: dimostrano il metodo, non sono scoperte.**"
    row: 0
    col: 0
    width: 24
    height: 3
  - name: "Differenze tra negozi spiegate"
    title: "Differenze tra negozi spiegate"
    model: "voltaria_demo"
    explore: "valutazione_modello"
    type: "single_value"
    fields: ["valutazione_modello.spiegata"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    filters: {"valutazione_modello.suddivisione": "Totale"}
    note_state: "collapsed"
    note_display: "hover"
    note_text: "Tra negozi dello stesso formato, su negozi mai visti dal modello"
    listen: {}
    row: 3
    col: 0
    width: 6
    height: 3
  - name: "Errore medio del modello"
    title: "Errore medio del modello"
    model: "voltaria_demo"
    explore: "valutazione_modello"
    type: "single_value"
    fields: ["valutazione_modello.errore"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    filters: {"valutazione_modello.suddivisione": "Totale"}
    listen: {}
    row: 3
    col: 6
    width: 6
    height: 3
  - name: "Errore usando solo il formato"
    title: "Errore usando solo il formato"
    model: "voltaria_demo"
    explore: "valutazione_modello"
    type: "single_value"
    fields: ["valutazione_modello.errore_base"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    filters: {"valutazione_modello.suddivisione": "Totale"}
    listen: {}
    row: 3
    col: 12
    width: 6
    height: 3
  - name: "Negozi sotto le attese"
    title: "Negozi sotto le attese"
    model: "voltaria_demo"
    explore: "negozi"
    type: "single_value"
    fields: ["negozi.numero_negozi"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    filters: {"negozi.sotto_attese": "yes"}
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 3
    col: 18
    width: 6
    height: 3
  - name: "Vendite al mq: attese contro reali"
    title: "Vendite al mq: attese contro reali"
    model: "voltaria_demo"
    explore: "negozi"
    type: "looker_scatter"
    fields: ["negozi.nome", "negozi.vendite_mq_attese", "negozi.vendite_mq_reali"]
    filters: {"negozi.negozio_nuovo": "no"}
    sorts: ["negozi.vendite_mq_attese"]
    limit: 150
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: "Vendite al mq attese"
    hidden_fields: []
    series_colors: {"negozi.vendite_mq_reali": "#257de0"}
    plot_size_by_field: false
    point_style: "circle"
    trend_lines: [{"color": "#9aa3ad", "label_position": "right", "order": 3, "period": 7, "regression_type": "linear", "series_index": 1, "show_label": false}]
    note_state: "collapsed"
    note_display: "hover"
    note_text: "Sopra la linea: il negozio vende più di quanto la zona lascia prevedere"
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 6
    col: 0
    width: 14
    height: 10
  - name: "Quanto pesa ogni fattore"
    title: "Quanto pesa ogni fattore"
    model: "voltaria_demo"
    explore: "contributi"
    type: "looker_bar"
    fields: ["contributi.fattore", "contributi.peso_medio"]
    sorts: ["contributi.peso_medio desc"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    series_colors: {"contributi.peso_medio": "#257de0"}
    show_value_labels: true
    note_state: "collapsed"
    note_display: "hover"
    note_text: "Effetto medio, in più o in meno, sulle vendite attese"
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 6
    col: 14
    width: 10
    height: 10
  - name: "Elenco negozi sotto le attese"
    title: "Negozi sotto le attese"
    model: "voltaria_demo"
    explore: "negozi"
    type: "looker_grid"
    fields: ["negozi.nome", "negozi.vendite_mq_reali", "negozi.vendite_mq_attese", "negozi.scostamento_pct", "negozi.forza_zona", "negozi.indicazione"]
    filters: {"negozi.sotto_attese": "yes"}
    sorts: ["negozi.scostamento_pct"]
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
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 16
    col: 0
    width: 12
    height: 9
  - name: "Negozi sopra le attese"
    title: "Negozi sopra le attese"
    model: "voltaria_demo"
    explore: "negozi"
    type: "looker_grid"
    fields: ["negozi.nome", "negozi.vendite_mq_reali", "negozi.vendite_mq_attese", "negozi.scostamento_pct", "negozi.forza_zona", "negozi.indicazione"]
    filters: {"negozi.sopra_attese": "yes"}
    sorts: ["negozi.scostamento_pct desc"]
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
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 16
    col: 12
    width: 12
    height: 9
  - name: "Gruppi di contesto"
    title: "Gruppi di contesto"
    model: "voltaria_demo"
    explore: "negozi"
    type: "looker_grid"
    fields: ["negozi.gruppo", "negozi.numero_negozi", "negozi.concorrenti_medi", "negozi.complementari_medi", "negozi.vendite_mq_reali"]
    sorts: ["negozi.gruppo"]
    show_view_names: false
    show_row_numbers: false
    truncate_text: false
    size_to_fit: true
    table_theme: "white"
    limit_displayed_rows: false
    header_font_size: "12"
    rows_font_size: "12"
    enable_conditional_formatting: false
    note_state: "collapsed"
    note_display: "hover"
    note_text: "Famiglie trovate con il clustering sul contesto Overture"
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 25
    col: 0
    width: 12
    height: 7
  - name: "Cosa spiega la variazione dei ricavi tra i due anni"
    title: "Cosa spiega la variazione dei ricavi tra i due anni"
    model: "voltaria_demo"
    explore: "fattori_variazione"
    type: "looker_grid"
    fields: ["fattori_variazione.segmento", "fattori_variazione.differenza", "fattori_variazione.variazione", "fattori_variazione.inattesa", "fattori_variazione.inattesa_assoluta"]
    filters: {"fattori_variazione.totale": "no"}
    sorts: ["fattori_variazione.inattesa_assoluta desc"]
    limit: 12
    hidden_fields: ["fattori_variazione.inattesa_assoluta"]
    show_view_names: false
    show_row_numbers: false
    truncate_text: false
    size_to_fit: true
    table_theme: "white"
    limit_displayed_rows: false
    header_font_size: "12"
    rows_font_size: "12"
    enable_conditional_formatting: false
    note_state: "collapsed"
    note_display: "hover"
    note_text: "AI.KEY_DRIVERS. Differenza inattesa: quanto il segmento si discosta dal resto della rete. Variazione vuota = segmento nuovo. Non segue i filtri"
    listen: {}
    row: 25
    col: 12
    width: 12
    height: 7
