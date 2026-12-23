# Demo Voltaria: catena di FANTASIA. Vendite, ingressi, target e online sono dati sintetici.
connection: "glen-sandbox"
label: "Voltaria demo"

# Elenco esplicito: il progetto puo' contenere anche altri modelli
include: "/**/andamento_previsto.view.lkml"
include: "/**/anomalie.view.lkml"
include: "/**/calendario.view.lkml"
include: "/**/categorie.view.lkml"
include: "/**/confronto_fonti.view.lkml"
include: "/**/contesto_overture.view.lkml"
include: "/**/contributi.view.lkml"
include: "/**/eventi_zona.view.lkml"
include: "/**/fattori_variazione.view.lkml"
include: "/**/gemelli.view.lkml"
include: "/**/negozi.view.lkml"
include: "/**/ordini_online.view.lkml"
include: "/**/performance.view.lkml"
include: "/**/places_concorrenza.view.lkml"
include: "/**/places_contesto.view.lkml"
include: "/**/places_evoluzione.view.lkml"
include: "/**/places_zone.view.lkml"
include: "/**/valutazione_modello.view.lkml"
include: "/**/zone_apertura.view.lkml"
include: "/**/zone_online.view.lkml"
include: "/**/d01_performance_rete.dashboard.lookml"
include: "/**/d02_perche_va_cosi.dashboard.lookml"
include: "/**/d03_scheda_negozio.dashboard.lookml"
include: "/**/d04_concorrenza_quartiere.dashboard.lookml"
include: "/**/d05_evoluzione_zona.dashboard.lookml"
include: "/**/d06_dove_aprire_chiudere.dashboard.lookml"
include: "/**/d07_fisico_online.dashboard.lookml"
include: "/**/d08_places_vs_overture.dashboard.lookml"

week_start_day: monday
# Solo cache dei risultati, nessuna tabella persistente: le query Places costano a ogni esecuzione
persist_for: "24 hours"

explore: performance {
  label: "1. Vendite e obiettivi"
  description: "Ricavi, margine, conversione, target e vendite al mq per negozio, giorno e categoria. Dati sintetici da dicembre 2024 a novembre 2026"
  join: negozi {
    type: left_outer
    relationship: many_to_one
    sql_on: ${performance.id_negozio} = ${negozi.id_negozio} ;;
  }
  join: categorie {
    type: left_outer
    relationship: many_to_one
    sql_on: ${performance.id_categoria} = ${categorie.id_categoria} ;;
  }
  join: calendario {
    type: left_outer
    relationship: many_to_one
    sql_on: ${performance.data_raw} = ${calendario.data} ;;
  }
}

explore: negozi {
  label: "2. Analisi dei negozi"
  description: "Una riga per negozio: vendite reali contro attese, forza della zona, concorrenti, indicazione. Comprende i concorrenti Places dal vivo"
  join: places_concorrenza {
    type: left_outer
    relationship: one_to_one
    sql_on: ${negozi.id_negozio} = ${places_concorrenza.id_negozio} ;;
  }
}

explore: contesto_overture {
  label: "3. Contesto a 500 m, 1 km e 3 km"
  description: "Che cosa c'è intorno ai negozi, secondo Places e secondo Overture"
  join: places_contesto {
    type: left_outer
    relationship: one_to_one
    sql_on: ${contesto_overture.id_negozio} = ${places_contesto.id_negozio} AND ${contesto_overture.raggio_m} = ${places_contesto.raggio_m} ;;
  }
  join: negozi {
    type: left_outer
    relationship: many_to_one
    sql_on: ${contesto_overture.id_negozio} = ${negozi.id_negozio} ;;
  }
}

explore: places_evoluzione {
  label: "4. Evoluzione della zona"
  description: "Andamento mensile dei luoghi intorno ai negozi, rispetto alla media italiana"
  join: negozi {
    type: left_outer
    relationship: many_to_one
    sql_on: ${places_evoluzione.id_negozio} = ${negozi.id_negozio} ;;
  }
}

explore: zone_apertura {
  label: "5. Dove aprire"
  description: "Zone candidate con vendite attese e punteggio"
  join: places_zone {
    type: left_outer
    relationship: one_to_one
    sql_on: ${zone_apertura.cap} = ${places_zone.cap} ;;
  }
}

explore: ordini_online {
  label: "6. Online"
  description: "Ordini online per CAP e distanza dal negozio. Dati sintetici"
  join: zone_online {
    type: left_outer
    relationship: many_to_one
    sql_on: ${ordini_online.cap} = ${zone_online.cap} ;;
  }
  join: negozi {
    type: left_outer
    relationship: many_to_one
    sql_on: ${zone_online.id_negozio} = ${negozi.id_negozio} ;;
  }
}

explore: contributi {
  label: "Fattori della zona"
  description: "Quanto ogni fattore sposta le vendite attese"
  join: negozi {
    type: left_outer
    relationship: many_to_one
    sql_on: ${contributi.id_negozio} = ${negozi.id_negozio} ;;
  }
}

explore: gemelli {
  label: "Negozi gemelli"
  description: "I 5 negozi più simili a quello scelto"
  join: negozi {
    type: left_outer
    relationship: many_to_one
    sql_on: ${gemelli.id_negozio} = ${negozi.id_negozio} ;;
  }
  join: gemello {
    view_label: "Negozio gemello"
    from: negozi
    type: left_outer
    relationship: many_to_one
    sql_on: ${gemelli.id_gemello} = ${gemello.id_negozio} ;;
  }
}

explore: andamento_previsto {
  label: "Andamento e previsione"
  description: "Ricavi mensili reali e previsti"
  join: negozi {
    type: left_outer
    relationship: many_to_one
    sql_on: ${andamento_previsto.id_negozio} = ${negozi.id_negozio} ;;
  }
}

explore: anomalie {
  label: "Anomalie"
  description: "Giorni fuori norma da settembre a novembre 2026"
  join: negozi {
    type: left_outer
    relationship: many_to_one
    sql_on: ${anomalie.id_negozio} = ${negozi.id_negozio} ;;
  }
  join: eventi_zona {
    type: left_outer
    relationship: many_to_one
    sql_on: ${anomalie.id_negozio} = ${eventi_zona.id_negozio} AND DATE_DIFF(${anomalie.data_raw}, ${eventi_zona.data}, DAY) BETWEEN 0 AND 2 ;;
  }
}

explore: valutazione_modello {
  label: "Qualità del modello"
  description: "Errore della regressione su negozi mai visti"
}

explore: fattori_variazione {
  label: "Cosa spiega la variazione"
  description: "Segmenti che spiegano la differenza di ricavi tra i due anni"
}

explore: confronto_fonti {
  label: "Places contro Overture"
  description: "Informazioni disponibili nelle due fonti per i negozi di elettronica in Italia"
}
