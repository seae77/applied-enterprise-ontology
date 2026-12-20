// Arithmatex marks the formulae. Revisit them on Material's instant navigation.
window.MathJax = {
  options: { ignoreHtmlClass: ".*", processHtmlClass: "arithmatex" },
  startup: {
    typeset: false,
    pageReady() {
      let pending = Promise.resolve()
      document$.subscribe(() => {
        pending = pending.then(() => {
          MathJax.typesetClear()
          MathJax.texReset()
          return MathJax.typesetPromise([document.querySelector("article")])
        }).catch(error => console.error("MathJax", error))
      })
      return pending
    }
  }
}
