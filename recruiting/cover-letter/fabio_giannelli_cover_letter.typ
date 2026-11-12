#import "style.typ": *

#let company = sys.inputs.at("company-name", default: "[Company name]")

#show: letter.with(
  subtitle: "Mobile Native & Flutter Developer",
  contacts: (
    "email: giannellifabio93@gmail.com",
    "phone: (+39) 3663397167 · (+34) 644294690",
    "website: fabiogiannelli.dev",
    "linkedin: linkedin.com/in/fabiogiannelli",
    "location: Bari (BA), 70122, Italy",
  ),
  heading: "Cover letter",
  label: "Company",
  company: company,
  lang: "en",
)

*Dear Hiring Team,*

I am Fabio, a mobile developer who genuinely enjoys turning ideas into products people can use every day. Coding has never felt like just a job to me: it is the mix of creativity, problem-solving and continuous learning that keeps me curious and motivated.

Throughout my career, I have worked across Flutter, native Android and native iOS, contributing to products in gaming, ecommerce, banking, healthcare, energy, automotive and real estate. I have built and maintained cross-platform applications, native features, WebView integrations, complex navigation flows and scalable architectures. I am comfortable moving between Dart, Kotlin and Swift, collaborating with designers and backend teams, reviewing code and helping turn requirements into reliable releases.

#accent-card[
  My recent work includes multi-flavor Flutter casino apps for brands such as Goldbet, Lottomatica and Planetwin365, where I have handled game journeys, JavaScript bridges, responsible-gaming features, search and lifecycle edge cases. I also work on the PetLink app, focusing on owner and pet profiles, lost-and-found flows, notifications and releases. Earlier projects gave me the opportunity to lead international mobile teams and build applications for companies including Oniverse, Casavo, Amplifon, DentalPro, Engie, BPER and Stellantis.
]

What I bring to a team is more than a list of technologies. I like understanding why a feature matters, discussing practical solutions and taking ownership until the result works well for both the user and the business. I enjoy clean, maintainable code, but I also know that good software comes from communication, sensible trade-offs and people who are willing to learn from one another.

#note-card[
  Outside work, I am passionate about gaming and training. Gaming feeds my interest in technology, interaction and carefully designed experiences; training has taught me consistency, patience and the value of improving a little every day. Those interests reflect the way I approach development too: focused, curious and always ready for the next challenge.
]

I would be happy to bring my mobile experience, energy and hands-on attitude to *#company*. I would also enjoy hearing more about your team, the product and the challenges you are working on.

Thanks for your time,

#signature("Fabio Giannelli")
