#import "style.typ": *

#let company = sys.inputs.at("company-name", default: "Nome Azienda")

#show: letter.with(
  subtitle: "Sviluppatore Mobile Nativo & Flutter",
  contacts: (
    "email: giannellifabio93@gmail.com",
    "phone: (+39) 3663397167 · (+34) 644294690",
    "website: fabiogiannelli.dev",
    "linkedin: linkedin.com/in/fabiogiannelli",
    "location: Bari (BA), 70122, Italy",
  ),
  heading: "Lettera di presentazione",
  label: "Azienda",
  company: company,
  lang: "it",
)

*Gentile team di selezione,*

Sono Fabio, uno sviluppatore mobile a cui piace davvero trasformare le idee in prodotti che le persone possano usare ogni giorno. Per me programmare non è mai stato soltanto un lavoro: è l'incontro tra creatività, risoluzione dei problemi e apprendimento continuo a mantenermi curioso e motivato.

Nel corso della mia carriera ho lavorato con Flutter, Android nativo e iOS nativo, contribuendo a prodotti nei settori gaming, e-commerce, bancario, sanitario, energetico, automobilistico e immobiliare. Ho sviluppato e mantenuto applicazioni multipiattaforma, funzionalità native, integrazioni WebView, flussi di navigazione complessi e architetture scalabili. Mi muovo con naturalezza tra Dart, Kotlin e Swift, collaboro con designer e team backend, revisiono il codice e contribuisco a trasformare i requisiti in rilasci affidabili.

#accent-card[
  Tra i miei lavori più recenti ci sono app Flutter multi-flavor per casinò di brand come Goldbet, Lottomatica e Planetwin365, per le quali ho gestito flussi di gioco, bridge JavaScript, funzionalità di gioco responsabile, ricerca e casi limite del ciclo di vita. Lavoro inoltre all'app PetLink, concentrandomi sui profili di proprietari e animali, sui flussi per gli animali smarriti e ritrovati, sulle notifiche e sui rilasci. I progetti precedenti mi hanno dato l'opportunità di guidare team mobile internazionali e sviluppare applicazioni per aziende tra cui Oniverse, Casavo, Amplifon, DentalPro, Engie, BPER e Stellantis.
]

Ciò che porto in un team va oltre un semplice elenco di tecnologie. Mi piace capire perché una funzionalità è importante, confrontarmi su soluzioni concrete e assumermene la responsabilità fino a ottenere un risultato valido sia per l'utente sia per l'azienda. Apprezzo il codice pulito e manutenibile, ma so anche che un buon software nasce dalla comunicazione, da compromessi ragionati e da persone disposte a imparare le une dalle altre.

#note-card[
  Fuori dal lavoro, le mie passioni sono il gaming e l'allenamento. Il gaming alimenta il mio interesse per la tecnologia, l'interazione e le esperienze progettate con cura; l'allenamento mi ha insegnato costanza, pazienza e il valore di migliorare un po' ogni giorno. Questi interessi rispecchiano anche il mio approccio allo sviluppo: concentrato, curioso e sempre pronto per la prossima sfida.
]

Sarei felice di portare in *#company* la mia esperienza nel mobile, la mia energia e il mio approccio concreto. Mi farebbe inoltre piacere conoscere meglio il vostro team, il prodotto e le sfide su cui state lavorando.

Grazie per il tempo dedicatomi,

#signature("Fabio Giannelli")
