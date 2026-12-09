#import "/.shared/typst/utp.typ": *
#unit("chapters", "01-introduction-to-fintech")

= Introduction to FinTech <ch:intro-fintech>

#chapterguide[Start with the basic functions of a retail bank.][Distinguish disintermediation from unbundling and explain what drives each.]

== What a traditional bank does

#conceptfig([A bank connects savers and borrowers.], [Follow deposits and loans across the top, then interest and repayment along the return arrows.], label: <fig:bank-intermediary>)[
  #include "../figures/bank-flow.typ"
]

- #term[Store value.] Hold customer deposits in a regulated institution.
- #term[Move value.] Support cash, card payments, and transfers.
- #term[Lend value.] Use funds to make loans to households and businesses.

Banks earn interest spreads and fees while managing credit risk, liquidity, and compliance. Capital, trusted brands, branch and payment networks, and established customer relationships have historically made this model hard to enter.

== What FinTech changes

#term[FinTech] is technology-enabled innovation that changes how financial services are provided. It can redesign a product, process, application, or business model. A specialist can use digital distribution, automation, and new data to compete on one service.

#utptable[
  #tabularx(
    columns: (22%, 1fr),
    styles: (navy-bold,),
    header: ([Quality], [What it means in the course]),
    [User-friendly], [The product is built around the customer’s task rather than the bank’s internal process.],
    [Efficient], [Digital workflows reduce manual steps, paperwork, and avoidable operating cost.],
    [Transparent], [Pricing, status, and product information are made easier for customers to see and understand.],
    [Automated], [Software performs tasks that previously required repeated human processing.],
    [Accessible], [Internet and mobile distribution can reach users outside the physical branch network.],
  )
]

The lecture draws on definitions from the IMF/World Bank and the People’s Bank of China. Examples span deposits, lending and capital raising, insurance, investment, payments, clearing, and settlement.

== Why did FinTech emerge?

The slides connect the modern FinTech wave to both a #term[trust shock] and a #term[technology shift].

=== The post-2008 trust problem

The global financial crisis is presented as a major catalyst. Confidence in established institutions weakened, particularly among younger consumers. A new provider that had no role in the crisis could position itself around lower cost, clearer pricing, better interfaces, and greater transparency.

The lecture also argues that customers became less willing to organize their lives around banking hours and bank procedures. In a digital economy, users increasingly expect services to be available when needed, with status information visible immediately.

=== Digital natives and changing expectations

Millennials and later digital-native users grew up learning, buying, communicating, and sharing online. As a result, they compare a bank not only with another bank but with the best digital experiences they use elsewhere. Amazon, Google, Apple, and other technology leaders become the benchmark for speed, personalization, and usability.

#example[
  Suppose a customer can open an e-commerce account in minutes, receive real-time delivery updates, and get personalized recommendations. If a banking product takes days, demands repeated branch visits, and provides little status visibility, the customer experiences the bank’s process as friction even if the underlying financial product is sound. FinTech competition often targets exactly this gap.
]

The lecture cites a TransferWise survey in which respondents identified perceived security, lower cost, convenience, speed, and customer service as reasons for preferring technology providers. Treat those percentages as a lecture-era snapshot; the conceptual lesson is that #emph[non-price experience factors can be as strategically important as price].

== Disintermediation: cutting out part of the middle layer

#conceptfig([A marketplace can match investors and borrowers directly.], [Read the two paths to see how the role of the intermediary changes.], label: <fig:disintermediation>)[
  #canvas({
    let person = (draw: blue, fill: pale-blue, rounded: 2mm, min-width: 2.7, min-height: 1.1, align: center, font: font("small", weight: "bold", fill: navy))
    let old = (draw: muted, fill: pale-gray, rounded: 2mm, min-width: 3, min-height: 1.1, align: center, font: font("small", weight: "bold", fill: navy))
    let new = (draw: teal, fill: pale-teal, rounded: 2mm, min-width: 3, min-height: 1.1, align: center, font: font("small", weight: "bold", fill: navy))
    let arr = (line-width: widths.thick, draw: teal, end: arrow-tip("Stealth", length: 2.1mm, line: widths.thick))
    node((-5, 1), [Saver / investor], name: "a", ..person)
    node((0, 1), [Bank balance sheet], name: "b", ..old)
    node((5, 1), [Borrower], name: "c", ..person)
    connect("a", "b", ..arr)
    connect("b", "c", ..arr)
    node((-5, -1.3), [Saver / investor], name: "d", ..person)
    node((0, -1.3), [Digital marketplace], name: "e", ..new)
    node((5, -1.3), [Borrower], name: "f", ..person)
    connect("d", "e", ..arr)
    connect("e", "f", ..arr)
    node((0, -2.2), [The platform may match, score and service the transaction \
  without funding it like a traditional bank.], font: font("script", fill: muted), align: center)
  })
]

#term[Disintermediation] reduces or removes a traditional intermediary’s role. A P2P platform can still handle identity checks, risk assessment, contracting, and servicing.

- Fewer layers can lower borrowing costs and raise returns to investors.
- Investors may take on more direct credit risk.
- A matching platform can earn fees on volume and may need a different liquidity structure from a deposit-taking bank.

== Unbundling: attacking one part of the value chain

#conceptfig([A specialist can focus on one service in the bank’s bundle.], [In this example, the entrant targets lending.], label: <fig:unbundling>)[
  #canvas({
    let service = (..utpstep, draw: blue, fill: pale-blue, min-width: 2.26,
      min-height: 0.95, font: font("footnote", weight: "bold", fill: navy))
    let focus = (..service, draw: orange, fill: pale-orange)
    let entrant = (..service, draw: teal, fill: pale-teal, min-width: 2.75, min-height: 1.10)
    node((-5.6, 0), [Payments], name: "p", ..service)
    node((-2.8, 0), [Lending], name: "l", ..focus)
    node((0, 0), [Wealth], name: "w", ..service)
    node((2.8, 0), [Insurance], name: "i", ..service)
    node((5.6, 0), [Settlement], name: "s", ..service)
    node((-2.8, -1.85), [Single-purpose \ FinTech], name: "x", ..entrant)
    connect("x", "l", ..arr)
    node((0, -3.02), [A focused entrant does not need to rebuild the whole bank; \
  it needs to make one high-friction, valuable activity significantly better.], font: font("footnote", fill: muted), align: center)
  })
]

#term[Unbundling] separates a service from a wider bundle so a specialist can compete on that service.

The supplied lecture lists examples across the financial system:

- #term[Payments and settlement:] electronic payments, digital currencies, and distributed ledgers can change the payment process and cost structure.
- #term[Funding:] direct lending and crowdfunding connect savers and borrowers through digital channels using structured and unstructured data.
- #term[Asset management:] robo-advisory and AI-based tools can automate portfolio advice and monitoring.
- #term[Investment banking:] algorithmic trading and B2B platforms can create more direct links between buyers and sellers.
- #term[Insurance:] connected devices, data, and new usage patterns can change underwriting, distribution, and claims.

#note[
  Disintermediation changes #emph[who sits in the middle]. Unbundling changes #emph[how many services must be bought from the same provider]. The two often occur together, but they answer different questions.
]

== Where disruption is most likely

The lecture gives a compact strategic rule: incumbents are most vulnerable where #term[customer friction] meets a #term[large profit pool]. A digital entrant can therefore begin vertically, fix one painful process, gain the customer relationship, and later expand horizontally.

Typical sources of friction discussed in the slides include:

- long decision times in lending;
- opaque prices and fees;
- repeated paperwork and manual approval;
- products designed around internal silos rather than customer journeys;
- weak mobile experiences;
- limited access for thin-file, unbanked, or underbanked customers.

Digital players can combine platform models, data-intensive decision-making, and relatively asset-light operations. This is why the lecture repeatedly compares FinTech businesses with marketplaces: the strategic asset is often the software, data, network, and customer relationship rather than a large physical footprint.

== The main drivers of FinTech

The Week 1 deck groups the drivers into customer, technology, economic, and access forces. The following table consolidates them.

#utptable[
  #tabularx(
    columns: (23%, 1fr),
    styles: (navy-bold,),
    header: ([Driver], [Course explanation]),
    [Customer expectations], [Users expect 24/7 access, intuitive design, personalization, transparency, and fast service.],
    [Mobile culture], [Smartphones reduce dependence on branches and make financial services continuously reachable.],
    [AI, cloud, and big data], [Scalable computing and analytics lower the cost of building data-driven services and automate decisions.],
    [New digital value systems], [Digital currencies and new credit/payment mechanisms create alternatives to older infrastructure.],
    [Trust and transparency], [Post-crisis skepticism creates room for providers that communicate more clearly and appear customer-centric.],
    [Financial stress and liquidity needs], [Consumers value tools that help them manage payments, liquidity, savings, and investments under economic pressure.],
    [Unbanked and underbanked demand], [Large populations remain poorly served by conventional models and represent both a social need and a market opportunity.],
    [Lower barriers to entry], [Internet and mobile distribution allow new firms to reach users without first building a branch network.],
  )
]

The course also highlights #term[data] as a distinctive advantage. Digital firms can gather, process, and interpret formal and social information to learn about customers and businesses. The strategic value is not simply collecting more data; it is turning data into faster and more relevant decisions.

== Why customers may prefer FinTech propositions

Across the introductory deck, the value proposition repeatedly reduces to four ideas:

+ #term[Better customer experience.] Design the process around the customer’s task.
+ #term[Lower cost or better pricing.] A lighter operating model can reduce fees or improve rates.
+ #term[Faster decisions.] Automation and data reduce waiting and manual approval layers.
+ #term[Access to underserved segments.] Alternative distribution and data can serve users rejected or ignored by traditional models.

Think of a traditional bank as a department store that tries to sell every financial product. An unbundled FinTech is a specialist shop that chooses one category and tries to make the selection, price, and checkout experience dramatically better. The specialist does not need to be better at everything to take meaningful business away from the department store.

== Opportunities created by FinTech

The lecture describes several system-level opportunities:

- reduce transaction costs and operational friction;
- increase efficiency and competitive pressure;
- narrow information asymmetry through better data and analytics;
- broaden access to financial services, especially for underserved users;
- improve international payments and remittances;
- support regulatory compliance and supervisory processes with technology;
- enable more inclusive economic growth.

These opportunities create the bridge to Chapter~@ch:financial-inclusion, where the course asks who is excluded by the traditional system and how digital finance can change the economics of serving them.

== Threats to incumbent financial institutions

The Week 1 slides identify the main competitive threats as erosion of brand equity, market share, margins, information-security confidence, and customer retention. They also group incumbent challenges into a memorable set of “six Cs.” The source slides explicitly name culture, customers, competition, computers, compliance, and costs.

#utptable[
  #tabularx(
    columns: (18%, 1fr),
    styles: (navy-bold,),
    header: ([The C], [Pressure on the incumbent]),
    [Culture], [Become customer-centric, lean, automated, and agile while balancing institutional constraints.],
    [Customers], [Deal with empowered, demanding, sometimes confused, and occasionally malicious users.],
    [Competition], [Compete with aggressive, global, digitally native entrants rather than only peer banks.],
    [Computers], [Adopt new technology while maintaining always-connected, multi-device services.],
    [Compliance], [Handle fraud, cybersecurity, regulation, governance, risk, and compliance requirements.],
    [Costs], [Improve returns and efficiency while reducing expensive infrastructure and process overhead.],
  )
]

== Challenges faced by FinTech firms themselves

FinTechs are challengers, but the lecture is clear that they face serious constraints too.

=== Regulatory uncertainty and compliance

Financial services are highly regulated and requirements vary between jurisdictions. The slides stress that regulators may support innovation while still expecting firms to take compliance seriously. A young company must understand licensing, consumer protection, anti-financial-crime obligations, and which authority governs which activity.

=== Talent

FinTech firms compete for people who can combine software engineering, data, financial knowledge, security, design, and regulatory understanding. A strong idea does not become a scalable product without the right technical and domain talent.

=== Scaling the customer base

A B2C FinTech may need a very large user base before unit economics become sustainable. The Week 1 lecture uses Revolut and robo-advisory customer-acquisition costs as examples of the tension between rapid growth and profitability.

=== Raising capital

Financial services products can be expensive to build and launch, particularly when licensing, compliance, and security requirements are substantial. A company can therefore have a compelling customer proposition but still fail if it cannot finance the path to scale.

=== Cybersecurity

A digitally native financial provider is an attractive target. The slides emphasize that attackers are increasingly organized and capable, so security is not an optional technical feature; it is part of the firm’s financial and reputational viability.

#warning[
  Do not assume that “digital” automatically means “cheap, safe, and scalable.” A FinTech can avoid branches and legacy systems yet still face high customer-acquisition costs, compliance costs, fraud losses, cyber risk, and the need for substantial investment capital.
]

== The global and Southeast Asian context

The course uses dated investment and company examples to show that FinTech is a global phenomenon with a particularly strong Asian presence. One lecture snapshot notes that the United States and China dominated many of the largest 2018 FinTech VC deals, while a later H1 2022 snapshot reports substantial investment across Asia-Pacific, the Americas, and EMEA.

Singapore is presented as an ASEAN FinTech hub because of its regulatory environment, policy support, ease of doing business, technology ecosystem, and concentration of FinTech firms. The slides then use Southeast Asian technology companies to illustrate how FinTech can become embedded inside larger digital ecosystems.

#utptable[
  #tabularx(
    columns: (19%, 1fr),
    styles: (navy-bold,),
    header: ([Lecture example], [Why it matters to the course argument]),
    [Grab], [Shows the convergence of transport, delivery, digital financial services, and digital banking ambitions.],
    [GoTo], [Demonstrates a super-app ecosystem combining on-demand services, commerce, and financial products.],
    [Sea], [Illustrates the movement from e-commerce and digital services into licensed digital banking.],
    [OVO], [Shows an e-wallet expanding into P2P lending, investment, and insurance through partnerships and acquisitions.],
    [Bitkub], [Connects the FinTech ecosystem to the cryptocurrency exchange sector.],
  )
]

The valuations, ownership percentages, user counts, and listing details in these examples are best read as historical lecture snapshots. Their educational purpose is to show #emph[ecosystem expansion]: a technology firm can use an existing user base and digital engagement to add financial services.

== A single mental model for Week 1

#utpfig([A single mental model for the course. A customer or institutional friction invites a technology, the technology enables a new business model, and the new model brings competition, access, and new risks.], label: <fig:fintech-mental-model>)[
  #canvas({
    let box-style = (draw: blue, fill: pale-blue, rounded: 2mm, text-width: 3, min-height: 1.35, align: center, font: font("script", weight: "bold", fill: navy))
    let box2 = (draw: teal, fill: pale-teal, rounded: 2mm, text-width: 3, min-height: 1.35, align: center, font: font("script", weight: "bold", fill: navy))
    let box3 = (draw: orange, fill: pale-orange, rounded: 2mm, text-width: 3, min-height: 1.35, align: center, font: font("script", weight: "bold", fill: navy))
    let arr = (line-width: widths.thick, draw: teal, end: arrow-tip("Stealth", length: 2mm, line: widths.thick))
    node((-4.8, 0), [FRICTION \
  cost, delay, poor CX, exclusion], name: "f", ..box-style)
    node((-1.6, 0), [TECHNOLOGY \
  mobile, data, AI, cloud], name: "t", ..box2)
    node((1.6, 0), [NEW MODEL \
  unbundle, platform, automate], name: "m", ..box2)
    node((4.8, 0), [OUTCOME \
  competition, access, new risks], name: "o", ..box3)
    connect("f", "t", ..arr)
    connect("t", "m", ..arr)
    connect("m", "o", ..arr)
  })
]

When you encounter a new FinTech case, ask four questions:

+ What customer or institutional friction is being targeted?
+ What technology makes a different process possible?
+ Which part of the financial value chain is being unbundled or re-intermediated?
+ What new risk, regulation, or sustainability problem appears as a result?

#exercises[
  Choose one financial app you use or know. Identify: (1) the traditional bank function it replaces or improves, (2) whether it is disintermediating or unbundling, (3) the main source of customer friction it solves, and (4) the new risk created by moving the task online.
]
