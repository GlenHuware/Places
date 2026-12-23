- dashboard: d08_places_vs_overture
  title: "8. Places contro Overture"
  description: "Perché pagare Places Insights?"
  layout: newspaper
  preferred_viewer: dashboards-next
  crossfilter_enabled: true
  filters:
  - name: "Raggio"
    title: "Raggio"
    type: field_filter
    default_value: "1 km"
    allow_multiple_values: false
    required: false
    model: voltaria_demo
    explore: contesto_overture
    field: contesto_overture.raggio
    ui_config:
      type: button_toggles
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
    body_text: "**Perché pagare Places Insights?** Stessi negozi, stessi raggi, due fonti. Overture è gratuita e si può conservare; Places aggiunge rating, orari, servizi e 36 mesi di storico. Le categorie delle due fonti non coincidono del tutto. Per Overture contiamo solo i luoghi con confidenza da 0,6 in su."
    row: 0
    col: 0
    width: 24
    height: 2
  - name: "Concorrenti medi: Places"
    title: "Concorrenti medi: Places"
    model: "voltaria_demo"
    explore: "contesto_overture"
    type: "single_value"
    fields: ["places_contesto.pl_concorrenti"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Raggio": "contesto_overture.raggio", "Formato": "negozi.formato", "Regione": "negozi.regione"}
    row: 2
    col: 0
    width: 6
    height: 3
  - name: "Concorrenti medi: Overture"
    title: "Concorrenti medi: Overture"
    model: "voltaria_demo"
    explore: "contesto_overture"
    type: "single_value"
    fields: ["contesto_overture.ov_concorrenti"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Raggio": "contesto_overture.raggio", "Formato": "negozi.formato", "Regione": "negozi.regione"}
    row: 2
    col: 6
    width: 6
    height: 3
  - name: "Tutti i luoghi: Places"
    title: "Tutti i luoghi: Places"
    model: "voltaria_demo"
    explore: "contesto_overture"
    type: "single_value"
    fields: ["places_contesto.pl_luoghi"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Raggio": "contesto_overture.raggio", "Formato": "negozi.formato", "Regione": "negozi.regione"}
    row: 2
    col: 12
    width: 6
    height: 3
  - name: "Tutti i luoghi: Overture"
    title: "Tutti i luoghi: Overture"
    model: "voltaria_demo"
    explore: "contesto_overture"
    type: "single_value"
    fields: ["contesto_overture.ov_luoghi"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Raggio": "contesto_overture.raggio", "Formato": "negozi.formato", "Regione": "negozi.regione"}
    row: 2
    col: 18
    width: 6
    height: 3
  - name: "Concorrenti per formato"
    title: "Concorrenti per formato"
    model: "voltaria_demo"
    explore: "contesto_overture"
    type: "looker_column"
    fields: ["negozi.formato", "places_contesto.pl_concorrenti", "contesto_overture.ov_concorrenti"]
    sorts: ["negozi.formato"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    series_colors: {"places_contesto.pl_concorrenti": "#257de0", "contesto_overture.ov_concorrenti": "#f47230"}
    show_value_labels: true
    listen: {"Raggio": "contesto_overture.raggio", "Formato": "negozi.formato", "Regione": "negozi.regione"}
    row: 5
    col: 0
    width: 12
    height: 8
  - name: "Informazioni disponibili sui negozi di elettronica in Italia"
    title: "Informazioni disponibili sui negozi di elettronica in Italia"
    model: "voltaria_demo"
    explore: "confronto_fonti"
    type: "looker_bar"
    fields: ["confronto_fonti.voce", "confronto_fonti.quota_places", "confronto_fonti.quota_overture"]
    sorts: ["confronto_fonti.voce"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    series_colors: {"confronto_fonti.quota_places": "#257de0", "confronto_fonti.quota_overture": "#f47230"}
    show_value_labels: true
    note_state: "collapsed"
    note_display: "hover"
    note_text: "0% = informazione non presente in quella fonte. Marchio: per l'Italia Places Insights non lo fornisce"
    listen: {}
    row: 5
    col: 12
    width: 12
    height: 8
  - name: "Le due fonti sono d'accordo? Concorrenti per negozio"
    title: "Le due fonti sono d'accordo? Concorrenti per negozio"
    model: "voltaria_demo"
    explore: "contesto_overture"
    type: "looker_scatter"
    fields: ["negozi.nome", "contesto_overture.ov_concorrenti", "places_contesto.pl_concorrenti"]
    sorts: ["contesto_overture.ov_concorrenti"]
    limit: 150
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: "Concorrenti secondo Overture"
    series_colors: {"places_contesto.pl_concorrenti": "#257de0"}
    listen: {"Raggio": "contesto_overture.raggio", "Formato": "negozi.formato", "Regione": "negozi.regione"}
    row: 13
    col: 0
    width: 12
    height: 9
  - name: "t8"
    type: "text"
    title_text: "In sintesi"
    body_text: "| | Places Insights | Overture Maps |\n|---|---|---|\n| Costo | A pagamento | Gratuito |\n| Storico | 36 mesi (gen 2024 - dic 2026) | Solo la versione corrente |\n| Rating, orari, servizi | Sì | No |\n| Marchio, telefono | No (Italia) | In parte |\n| Si può salvare | No, solo aggregati dal vivo | Sì |\n| Aggiornamento | Mensile | Mensile |\n\nFonti Overture: Meta, Microsoft, Foursquare e altri. Attribuzioni complete nel file di documentazione."
    row: 13
    col: 12
    width: 12
    height: 9
