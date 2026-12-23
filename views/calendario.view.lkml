view: calendario {
  label: "Calendario"
  sql_table_name: `hw-bi-glen-sandbox.demo_retail.dim_calendario` ;;

  dimension: data {
    primary_key: yes
    hidden: yes
    type: date
    label: "Data"
    description: "Giorno"
    sql: ${TABLE}.data ;;
    datatype: date
    convert_tz: no
  }

  dimension: giorno_settimana {
    type: string
    label: "Giorno della settimana"
    description: "Da lunedì a domenica"
    sql: ${TABLE}.giorno_settimana ;;
    order_by_field: giorno_settimana_num
  }

  dimension: giorno_settimana_num {
    hidden: yes
    type: number
    label: "Numero giorno settimana"
    description: "1 = lunedì"
    sql: ${TABLE}.giorno_settimana_num ;;
  }

  dimension: festivo {
    type: yesno
    label: "Festivo"
    description: "Giorno festivo nazionale"
    sql: ${TABLE}.festivo ;;
  }

  dimension: saldi {
    type: yesno
    label: "Periodo di saldi"
    description: "Date semplificate, uguali per tutte le regioni"
    sql: ${TABLE}.saldi ;;
  }

  dimension: black_friday {
    type: yesno
    label: "Periodo Black Friday"
    description: "Settimana del Black Friday e Cyber Monday"
    sql: ${TABLE}.black_friday ;;
  }

  dimension: natale {
    type: yesno
    label: "Periodo di Natale"
    description: "Dall'8 al 24 dicembre"
    sql: ${TABLE}.natale ;;
  }
}
