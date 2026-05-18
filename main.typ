#import "lib.typ": *

#let info = yaml("info.yaml")
#let trans = none
#let lang = sys.inputs.at("lang", default: "pt-br")

#if lang not in ("pt-br", "en-us") {
  panic("Argument 'lang' was not provided correctly! It must be either 'pt-br' or 'en-us'.")
}

#if lang == "pt-br" {
  trans = info.pt_br
} else {
  trans = info.en_us
}

#show: resume.with(
  author: info.name,
  margin: (
    x: 1.5cm,
    y: 1.5cm,
  ),
  font: "Calibri",
  font-size: 11pt,
  link-style: (
    underline: true,
    color: black,
  ),
)

#header(
  name: info.name,
  contacts: (
   ("mailto:" + info.email, info.email),
   ("tel:" + info.phone.raw, info.phone.pretty),
   ("https://" + info.github, info.github),
   ("https://" + info.linkedin, info.linkedin),
  )
)

== #trans.experience
#for experience in trans.experience_list {
  exp(
    role: experience.title,
    date: experience.date,
    organization: experience.organization,
    location: experience.location,
    details: [
      #for point in experience.points {
        list.item(eval(point, mode: "markup"))
      }
    ]
  )
}

== #trans.skills
#for skill in trans.skills_list [
  *#skill.category:* #skill.items \
]

== #trans.certifications
#for cert in trans.certifications_list {
  if type(cert) == str {
    list.item(cert)
  } else if type(cert) == dictionary {
    list.item(link(cert.link + "?lang=" + lang)[#cert.text])
  }
}

== #trans.academic_background
#for edu_item in trans.academic_list {
  edu(
    degree: edu_item.degree,
    date: edu_item.date,
    institution: edu_item.institution,
    location: edu_item.location,
  )
}