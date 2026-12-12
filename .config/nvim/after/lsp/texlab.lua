return {
    filetypes = { "tex", "plaintex", "bib", "ltx" },
    settings = {
        texlab = {
            bibtexFormatter = "texlab",
            chktex = {
                onEdit = false,
                onOpenAndSave = false,
            },
            diagnosticsDelay = 300,
            formatterLineLength = 80,
            latexFormatter = "latexindent",
            latexindent = {
                modifyLineBreaks = false,
            },
        },
    },
}
