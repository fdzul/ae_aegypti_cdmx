# Interactive Dashboard for Mapping the Potential Risk of Dengue Transmission in the Metropolitan Area of Mexico City

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24753236.svg)](https://doi.org/10.5281/zenodo.24753236)

Interactive dashboard (Quarto) with the probability maps of *Aedes aegypti* occurrence and of confirmed imported dengue cases, and the five-level epidemiological risk map, for the Mexico City Metropolitan Area. It accompanies the article **Mapping the Potential Risk of Dengue Transmission in the Metropolitan Area of Mexico City**.

**Live dashboard:** <https://eclectic-alfajores-088839.netlify.app>

## What it shows

The maps derive from the consensus (mean of the probabilities) of Random Forest, LightGBM and XGBoost models. The data on confirmed dengue cases are not distributed.

## Related software

- R package [`dengueriskcdmx`](https://fdzul.github.io/dengueriskcdmx/): data, rasters and the code of the machine-learning workflow.
- Python package [`dengueriskcdmx`](https://fdzul.github.io/dengueriskcdmx-py/) (`pip install dengueriskcdmx`).
- Part of the [dengueverse](https://fdzul.github.io/dengueverse/).

## Citation

Software DOI (all versions): [10.5281/zenodo.24753236](https://doi.org/10.5281/zenodo.24753236). See also `CITATION.cff` (GitHub: *Cite this repository*).

## License

MIT.
