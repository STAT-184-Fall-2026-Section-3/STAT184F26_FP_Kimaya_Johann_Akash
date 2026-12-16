# Stat 184 Final Project--Fall 2026

## Description

For our final project, we explored how the price of McDonald's menu items is related to calorie content and the number of nutrients to limit. We used two data sets from Kaggle and performed data cleaning, data wrangling, and exploratory data analysis in R. We created summary tables, boxplots, and a scatterplot to better understand the relationships between menu prices, food categories, and nutritional content.

## Takeaways

- Calorie content/nutritional value alone does not explain the differences in menu prices
- Food category appears to play an important role in determining menu prices
- Salads were relatively expensive despite having fewer calories, while desserts were cheaper despite having more calories
- Although items with more nutrients to limit tended to have higher prices, there were still many exceptions
- Overall, our findings suggest that menu prices are related to the type of food as well as its nutritional content

## Project Guidelines 

- [X] Read through README
- [X] Find 1 or 2 other individuals who you want to work with and form a team. (NOTE: unless you have specifically been given permission to do so, __you may not work alone__. If you need help finding a team, reach out to Abby.)
- [X] Create a repo using this template repo. Name your repo `STAT184F26_FP_Name1_Name2_Name3` where `Name#` is replaced with the first names of each team member.
  - [X] The owner of the repo should be `Stat184-Fall-2026-Section-3`. 
- [X] Make sure that each team member has access to the repo.
- [X] Come up with a topic and set of research questions your team will explore.
- [X] Complete and submit your group's teamwork contract (available on Nov. 30th)
- [X] Make a plan for your work. You should get your data sources and initial work plan approved by the end of class on Friday, Dec. 4.
- [X] Locate appropriate data sources for your project.
  - [X] Your main data source may __not__ be one that we used in class, nor be found in any R package, nor posted on Kaggle.com with accompanying analysis. Check out the following sources for inspiration:
    - [X] https://data.fivethirtyeight.com/
    - [X] https://cmustatistics.github.io/data-repository/
  - [X] You must have at least one supplementary data source to bring either more cases or more variables to your analysis.
- [X] Read in your data and perform any necessary data wrangling and cleaning.
- [X] Conduct Exploratory Data Analysis.
- [ ] Prepare a reproducible report.
  - [X] Use a QMD file; the output type is PDF.
  - [X] The report should be well organized with section headings
  - [X] Code should __only__ be found in a Code Appendix at the end for a PDF, not in the body of your report. Your code appendix should be entirely legible (not printed off the page of the PDF).
    - __TIP!__ The following code chunk can be added to a QMD file and will automatically build a section of code.
````
      ```{r codeAppend, ref.label=knitr::all_labels(), echo=TRUE, eval=FALSE}
      ```
````
  - [X] State your research questions and explain them.
  - [X] Describe the provenance of your data. That is, where did you get the data, who collected the data, for what purpose, who/what make up the cases.
  - [X] Explain how your data meet the FAIR and/or CARE Principles.
  - [X] Describe what attributes you'll focus your analysis on (mention if they are part of your data sets or if you created them out of your data sets).
  - [X] Create multiple data visualizations (tables and figures) that assist both the team and readers in understanding the data.
    - [X] Data visualizations should show a variety of your skills and geometries.
    - [ ] __Optional__: If your research question/data make sense to do so, try creating an advanced visualization (e.g., maps, networks).
    - [X] Data visualizations should be appropriately sized--not too small and not too big.
    - [X] Figures and Tables should have appropriate captions and appropriately cross-referenced in the body of your report.
    - [X] Your team must produce at least one table that is *not* a display of raw data (no raw data should be present in the body of the report).
    - [X] Your team must produce at least one plot/graph.
    - [X] There should be narrative text helping readers to better understand what the visualization helps them to learn about the data and context.
  - [X] Your report should narrative text (beyond explaining tables and figures) that explains the context and helps the reader make sense of what is going on.
  - [ ] __Optional:__ For those who want to challenge themselves further, feel free to include a section on using other statistical methods such as hypothesis testing, regression, ANOVA, or machine learning--see Chapter 18 of the Data Computing eBook.
  - [X]  You should properly cite any work you reference (including data) according to your choice of citation style. I've included files for APA7 and MLA9 as part of this template. If you want to use a different citation style, you will need download the CSL file from the [Zotero Style Respository](https://www.zotero.org/styles/) and include it in your team's repo.
- [X] Use GitHub to share changes and edits; there should be multiple commits to your repo.
  - [X] Each team member must have at least two (2) commits in the repo's history.
  - [X] There should be at must be at least one Pull Request that resulted in a successful merging of two branches.
  - [X] One team member should create the Pull Request while a *different* team member should review and complete the Pull Request.
  - [X] Ensure that I have access to your repo.
  - [ ] __Optional:__ Use the repo's Issues system to track and address any problems, core tasks, etc. 
- [X] All code should be written according to a Style Guide of your choice. List this Style Guide as a code comment in your first code chunk.
  - __Possible Style Guides:__ There are several different coding Style Guides you can follow; here are a few. [The BOAST Style Guide](https://educationshinyappteam.github.io/Style_Guide/coding.html), [The Tidyverse Style Guide](https://style.tidyverse.org/), [Google's R Style Guide](https://google.github.io/styleguide/Rguide.html)
- [X] Sign up for your Work-in-Progress Presentation (in-class, Dec. 2nd)
- [X] Complete your Work-in-Progress Presentation (details below)
- [X] Finalize your work and submit your report as a __PDF__ to the appropriate submission portal in Canvas by the deadline.
  - [X] As a comment on your submission, include a link to your team's project repo.
- [X] Each team member must complete their own copy of the Self & Peer Evaluations QMD file and upload the rendered file (HTML, PDF, or Word) to the appropriate submission portal in Canvas by the deadline (submission portal will not open until Finals Week).

