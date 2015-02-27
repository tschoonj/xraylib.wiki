* **[Physical constants](#physical-constants)**
* **[X-ray fluorescence line macros](#x-ray-fluorescence-line-macros)**
* **[Shell macros](#shell-macros)**
* **[Coster-Kronig transition macros](#coster-kronig-transition-macros)**
* **[Auger transition macros](#auger-transition-macros)**
* **[NIST compound catalog macros](#nist-compound-catalog-macros)**
* **[Radionuclide macros](#radionuclide-macros)**

This appendix contains tables of all macros that are used by the xraylib API. These will be substituted at compile-time (C, C++, Objective-C) or run-time with a corresponding integer. These integers have intentionally not been included in these tables as their direct usage is strongly discouraged: it is possible that these integers will change in future versions!

## Physical constants

xraylib provides several physical constants, which are commonly used in the field of X-ray physics. They are implemented as macros that are mapped to the corresponding values as provided by [NIST](http://physics.nist.gov). 

| Constant | Value | Unit | Macro |
|----------|-------|------|-------|
| Avogadro constant | 0.602214129 | mol<sup>-1</sup> &times; barn<sup>-1</sup> &times; cm<sup>2</sup> | `AVOGNUM` |
| Electron rest mass energy | 510.998928 | keV | `MEC2` |
| Square of classical electron radius | 0.079407877 | barn | `RE2` |
| Classical electron radius | 2.8179403267e-15 | m | `R_E` |
| keV to Å<sup>-1</sup> conversion | 12.39841930 | - | `KEV2ANGST` |

## X-ray fluorescence line macros

In this section an overview is presented of all macros that are being used by such functions as `LineEnergy`, `RadRate` and the `CS_FluorLine` family. Three types of macros are offered: [IUPAC](#iupac-x-ray-fluorescence-line-macros), [Siegbahn](#siegbahn-x-ray-fluorescence-line-macros) and [obsolete](#obsolete-x-ray-fluorescence-macros). The first two categories refer to individual XRF lines while the third category refers to groups of XRF lines. Usage of this last group is deprecated as explained in our manuscript [The xraylib library for X-ray—matter interactions. Recent developments](http://dx.doi.org/10.1016/j.sab.2011.09.011):

> Access to these functions from the xraylib API is managed through a number of macros which allow for the extraction of specific information, such as a particular XRF line or atomic shell. A number of examples can be found in our earlier work [13]. However, care should be taken when using the macros related to the XRF lines. Despite the longstanding recommendation by the International Union of Pure and Applied Chemistry (IUPAC) to designate an XRF line based on the atomic levels involved in the transition (e.g. K−L<sub>3</sub>), the Siegbahn notation is still widely used in X-ray spectroscopy. This notation (e.g. K<sub>α1</sub>), which classifies lines on the basis of their relative intensities, is very often used in a way that overlapping lines are referred to using a single notation: e.g. K<sub>α</sub> corresponds to both K<sub>α1</sub> and K<sub>α2</sub>. Another example concerns the L<sub>β</sub> line which actually indicates about twenty individual lines. This situation has an impact on how several functions from the xraylib API are used: Firstly, when retrieving an XRF cross section for a line group, the function must return the sum of the XRF cross sections of all lines belonging to that group. Secondly, a problem arises when calling the XRF line energy of a line group. One solution is returning an (weighted) average of the individual line energies. In the case of elements with a high atomic number, however, this would result in a line energy that would be absent from a real experimental spectrum (e.g. Pb K-L<sub>2</sub>: 72.8045 keV, K-L<sub>3</sub>: 74.9693). Thirdly, in the case of transition probabilities, it makes no sense to request e.g. this value for L<sub>β</sub> since it corresponds to several lines, originating from the L<sub>1</sub>, L<sub>2</sub> and L<sub>3</sub> shells! These issues were circumvented at an earlier stage by defining 4 Siegbahn macros `KA_LINE`, `KB_LINE`, `LA_LINE` and `LB_LINE` which correspond to K<sub>α1</sub>+K<sub>α2</sub>, K<sub>β1</sub> + K<sub>β2</sub>, L<sub>α1</sub> and L<sub>β1</sub>, respectively. These 4 macros were accompanied by a large number of IUPAC macros, each associated with an individual line. Recent xraylib versions have, however, been augmented with about 45 new Siegbahn macros retrieving individual XRF lines [33]. Their usage will resolve the above mentioned issues entirely. The original 4 Siegbahn macros are kept for backward compatibility but their usage is deprecated. When invoking functions with these macros, the returned values will be valid for the complete line group, which means that they will in some cases be different from older xraylib versions.

### IUPAC X-ray fluorescence line macros

| Transition | IUPAC macro        |
|------------|--------------:|
|K &larr; L<sub>1</sub>   | `KL1_LINE`  |
|K &larr; L<sub>2</sub>   | `KL2_LINE`  |
|K &larr; L<sub>3</sub>   | `KL3_LINE`  |
|K &larr; M<sub>1</sub>   | `KM1_LINE`  |
|K &larr; M<sub>2</sub>   | `KM2_LINE`  |
|K &larr; M<sub>3</sub>   | `KM3_LINE`  |
|K &larr; M<sub>4</sub>   | `KM4_LINE`  |
|K &larr; M<sub>5</sub>   | `KM5_LINE`  |
|K &larr; N<sub>1</sub>   | `KN1_LINE`  |
|K &larr; N<sub>2</sub>   | `KN2_LINE`  |
|K &larr; N<sub>3</sub>   | `KN3_LINE`  |
|K &larr; N<sub>4</sub>   | `KN4_LINE`  |
|K &larr; N<sub>5</sub>   | `KN5_LINE`  |
|K &larr; N<sub>6</sub>   | `KN6_LINE`  |
|K &larr; N<sub>7</sub>   | `KN7_LINE`  |
|K &larr; O   | `KO_LINE`  |
|K &larr; O<sub>1</sub>   | `KO1_LINE`  |
|K &larr; O<sub>2</sub>   | `KO2_LINE`  |
|K &larr; O<sub>3</sub>   | `KO3_LINE`  |
|K &larr; O<sub>4</sub>   | `KO4_LINE`  |
|K &larr; O<sub>5</sub>   | `KO5_LINE`  |
|K &larr; O<sub>6</sub>   | `KO6_LINE`  |
|K &larr; O<sub>7</sub>   | `KO7_LINE`  |
|K &larr; P   | `KP_LINE`  |
|K &larr; P<sub>1</sub>   | `KP1_LINE`  |
|K &larr; P<sub>2</sub>   | `KP2_LINE`  |
|K &larr; P<sub>3</sub>   | `KP3_LINE`  |
|K &larr; P<sub>4</sub>   | `KP4_LINE`  |
|K &larr; P<sub>5</sub>   | `KP5_LINE`  |
|L<sub>1</sub> &larr; L<sub>2</sub>   | `L1L2_LINE`  |
|L<sub>1</sub> &larr; L<sub>3</sub>   | `L1L3_LINE`  |
|L<sub>1</sub> &larr; M<sub>1</sub>   | `L1M1_LINE`  |
|L<sub>1</sub> &larr; M<sub>2</sub>   | `L1M2_LINE`  |
|L<sub>1</sub> &larr; M<sub>3</sub>   | `L1M3_LINE`  |
|L<sub>1</sub> &larr; M<sub>4</sub>   | `L1M4_LINE`  |
|L<sub>1</sub> &larr; M<sub>5</sub>   | `L1M5_LINE`  |
|L<sub>1</sub> &larr; N<sub>1</sub>   | `L1N1_LINE`  |
|L<sub>1</sub> &larr; N<sub>2</sub>   | `L1N2_LINE`  |
|L<sub>1</sub> &larr; N<sub>3</sub>   | `L1N3_LINE`  |
|L<sub>1</sub> &larr; N<sub>4</sub>   | `L1N4_LINE`  |
|L<sub>1</sub> &larr; N<sub>5</sub>   | `L1N5_LINE`  |
|L<sub>1</sub> &larr; N<sub>6</sub>   | `L1N6_LINE`  |
|L<sub>1</sub> &larr; N<sub>67</sub>   | `L1N67_LINE`  |
|L<sub>1</sub> &larr; N<sub>7</sub>   | `L1N7_LINE`  |
|L<sub>1</sub> &larr; O<sub>1</sub>   | `L1O1_LINE`  |
|L<sub>1</sub> &larr; O<sub>2</sub>   | `L1O2_LINE`  |
|L<sub>1</sub> &larr; O<sub>3</sub>   | `L1O3_LINE`  |
|L<sub>1</sub> &larr; O<sub>4</sub>   | `L1O4_LINE`  |
|L<sub>1</sub> &larr; O<sub>45</sub>   | `L1O45_LINE`  |
|L<sub>1</sub> &larr; O<sub>5</sub>   | `L1O5_LINE`  |
|L<sub>1</sub> &larr; O<sub>6</sub>   | `L1O6_LINE`  |
|L<sub>1</sub> &larr; O<sub>7</sub>   | `L1O7_LINE`  |
|L<sub>1</sub> &larr; P<sub>1</sub>   | `L1P1_LINE`  |
|L<sub>1</sub> &larr; P<sub>2</sub>   | `L1P2_LINE`  |
|L<sub>1</sub> &larr; P<sub>23</sub>   | `L1P23_LINE`  |
|L<sub>1</sub> &larr; P<sub>3</sub>   | `L1P3_LINE`  |
|L<sub>1</sub> &larr; P<sub>4</sub>   | `L1P4_LINE`  |
|L<sub>1</sub> &larr; P<sub>5</sub>   | `L1P5_LINE`  |
|L<sub>2</sub> &larr; L<sub>3</sub>   | `L2L3_LINE`  |
|L<sub>2</sub> &larr; M<sub>1</sub>   | `L2M1_LINE`  |
|L<sub>2</sub> &larr; M<sub>2</sub>   | `L2M2_LINE`  |
|L<sub>2</sub> &larr; M<sub>3</sub>   | `L2M3_LINE`  |
|L<sub>2</sub> &larr; M<sub>4</sub>   | `L2M4_LINE`  |
|L<sub>2</sub> &larr; M<sub>5</sub>   | `L2M5_LINE`  |
|L<sub>2</sub> &larr; N<sub>1</sub>   | `L2N1_LINE`  |
|L<sub>2</sub> &larr; N<sub>2</sub>   | `L2N2_LINE`  |
|L<sub>2</sub> &larr; N<sub>3</sub>   | `L2N3_LINE`  |
|L<sub>2</sub> &larr; N<sub>4</sub>   | `L2N4_LINE`  |
|L<sub>2</sub> &larr; N<sub>5</sub>   | `L2N5_LINE`  |
|L<sub>2</sub> &larr; N<sub>6</sub>   | `L2N6_LINE`  |
|L<sub>2</sub> &larr; N<sub>7</sub>   | `L2N7_LINE`  |
|L<sub>2</sub> &larr; O<sub>1</sub>   | `L2O1_LINE`  |
|L<sub>2</sub> &larr; O<sub>2</sub>   | `L2O2_LINE`  |
|L<sub>2</sub> &larr; O<sub>3</sub>   | `L2O3_LINE`  |
|L<sub>2</sub> &larr; O<sub>4</sub>   | `L2O4_LINE`  |
|L<sub>2</sub> &larr; O<sub>5</sub>   | `L2O5_LINE`  |
|L<sub>2</sub> &larr; O<sub>6</sub>   | `L2O6_LINE`  |
|L<sub>2</sub> &larr; O<sub>7</sub>   | `L2O7_LINE`  |
|L<sub>2</sub> &larr; P<sub>1</sub>   | `L2P1_LINE`  |
|L<sub>2</sub> &larr; P<sub>2</sub>   | `L2P2_LINE`  |
|L<sub>2</sub> &larr; P<sub>23</sub>   | `L2P23_LINE`  |
|L<sub>2</sub> &larr; P<sub>3</sub>   | `L2P3_LINE`  |
|L<sub>2</sub> &larr; P<sub>4</sub>   | `L2P4_LINE`  |
|L<sub>2</sub> &larr; P<sub>5</sub>   | `L2P5_LINE`  |
|L<sub>2</sub> &larr; Q<sub>1</sub>   | `L2Q1_LINE`  |
|L<sub>3</sub> &larr; M<sub>1</sub>   | `L3M1_LINE`  |
|L<sub>3</sub> &larr; M<sub>2</sub>   | `L3M2_LINE`  |
|L<sub>3</sub> &larr; M<sub>3</sub>   | `L3M3_LINE`  |
|L<sub>3</sub> &larr; M<sub>4</sub>   | `L3M4_LINE`  |
|L<sub>3</sub> &larr; M<sub>5</sub>   | `L3M5_LINE`  |
|L<sub>3</sub> &larr; N<sub>1</sub>   | `L3N1_LINE`  |
|L<sub>3</sub> &larr; N<sub>2</sub>   | `L3N2_LINE`  |
|L<sub>3</sub> &larr; N<sub>3</sub>   | `L3N3_LINE`  |
|L<sub>3</sub> &larr; N<sub>4</sub>   | `L3N4_LINE`  |
|L<sub>3</sub> &larr; N<sub>5</sub>   | `L3N5_LINE`  |
|L<sub>3</sub> &larr; N<sub>6</sub>   | `L3N6_LINE`  |
|L<sub>3</sub> &larr; N<sub>7</sub>   | `L3N7_LINE`  |
|L<sub>3</sub> &larr; O<sub>1</sub>   | `L3O1_LINE`  |
|L<sub>3</sub> &larr; O<sub>2</sub>   | `L3O2_LINE`  |
|L<sub>3</sub> &larr; O<sub>3</sub>   | `L3O3_LINE`  |
|L<sub>3</sub> &larr; O<sub>4</sub>   | `L3O4_LINE`  |
|L<sub>3</sub> &larr; O<sub>45</sub>   | `L3O45_LINE`  |
|L<sub>3</sub> &larr; O<sub>5</sub>   | `L3O5_LINE`  |
|L<sub>3</sub> &larr; O<sub>6</sub>   | `L3O6_LINE`  |
|L<sub>3</sub> &larr; O<sub>7</sub>   | `L3O7_LINE`  |
|L<sub>3</sub> &larr; P<sub>1</sub>   | `L3P1_LINE`  |
|L<sub>3</sub> &larr; P<sub>2</sub>   | `L3P2_LINE`  |
|L<sub>3</sub> &larr; P<sub>23</sub>   | `L3P23_LINE`  |
|L<sub>3</sub> &larr; P<sub>3</sub>   | `L3P3_LINE`  |
|L<sub>3</sub> &larr; P<sub>4</sub>   | `L3P4_LINE`  |
|L<sub>3</sub> &larr; P<sub>45</sub>   | `L3P45_LINE`  |
|L<sub>3</sub> &larr; P<sub>5</sub>   | `L3P5_LINE`  |
|L<sub>3</sub> &larr; Q<sub>1</sub>   | `L3Q1_LINE`  |
|M<sub>1</sub> &larr; M<sub>2</sub>   | `M1M2_LINE`  |
|M<sub>1</sub> &larr; M<sub>3</sub>   | `M1M3_LINE`  |
|M<sub>1</sub> &larr; M<sub>4</sub>   | `M1M4_LINE`  |
|M<sub>1</sub> &larr; M<sub>5</sub>   | `M1M5_LINE`  |
|M<sub>1</sub> &larr; N<sub>1</sub>   | `M1N1_LINE`  |
|M<sub>1</sub> &larr; N<sub>2</sub>   | `M1N2_LINE`  |
|M<sub>1</sub> &larr; N<sub>3</sub>   | `M1N3_LINE`  |
|M<sub>1</sub> &larr; N<sub>4</sub>   | `M1N4_LINE`  |
|M<sub>1</sub> &larr; N<sub>5</sub>   | `M1N5_LINE`  |
|M<sub>1</sub> &larr; N<sub>6</sub>   | `M1N6_LINE`  |
|M<sub>1</sub> &larr; N<sub>7</sub>   | `M1N7_LINE`  |
|M<sub>1</sub> &larr; O<sub>1</sub>   | `M1O1_LINE`  |
|M<sub>1</sub> &larr; O<sub>2</sub>   | `M1O2_LINE`  |
|M<sub>1</sub> &larr; O<sub>3</sub>   | `M1O3_LINE`  |
|M<sub>1</sub> &larr; O<sub>4</sub>   | `M1O4_LINE`  |
|M<sub>1</sub> &larr; O<sub>5</sub>   | `M1O5_LINE`  |
|M<sub>1</sub> &larr; O<sub>6</sub>   | `M1O6_LINE`  |
|M<sub>1</sub> &larr; O<sub>7</sub>   | `M1O7_LINE`  |
|M<sub>1</sub> &larr; P<sub>1</sub>   | `M1P1_LINE`  |
|M<sub>1</sub> &larr; P<sub>2</sub>   | `M1P2_LINE`  |
|M<sub>1</sub> &larr; P<sub>3</sub>   | `M1P3_LINE`  |
|M<sub>1</sub> &larr; P<sub>4</sub>   | `M1P4_LINE`  |
|M<sub>1</sub> &larr; P<sub>5</sub>   | `M1P5_LINE`  |
|M<sub>2</sub> &larr; M<sub>3</sub>   | `M2M3_LINE`  |
|M<sub>2</sub> &larr; M<sub>4</sub>   | `M2M4_LINE`  |
|M<sub>2</sub> &larr; M<sub>5</sub>   | `M2M5_LINE`  |
|M<sub>2</sub> &larr; N<sub>1</sub>   | `M2N1_LINE`  |
|M<sub>2</sub> &larr; N<sub>2</sub>   | `M2N2_LINE`  |
|M<sub>2</sub> &larr; N<sub>3</sub>   | `M2N3_LINE`  |
|M<sub>2</sub> &larr; N<sub>4</sub>   | `M2N4_LINE`  |
|M<sub>2</sub> &larr; N<sub>5</sub>   | `M2N5_LINE`  |
|M<sub>2</sub> &larr; N<sub>6</sub>   | `M2N6_LINE`  |
|M<sub>2</sub> &larr; N<sub>7</sub>   | `M2N7_LINE`  |
|M<sub>2</sub> &larr; O<sub>1</sub>   | `M2O1_LINE`  |
|M<sub>2</sub> &larr; O<sub>2</sub>   | `M2O2_LINE`  |
|M<sub>2</sub> &larr; O<sub>3</sub>   | `M2O3_LINE`  |
|M<sub>2</sub> &larr; O<sub>4</sub>   | `M2O4_LINE`  |
|M<sub>2</sub> &larr; O<sub>5</sub>   | `M2O5_LINE`  |
|M<sub>2</sub> &larr; O<sub>6</sub>   | `M2O6_LINE`  |
|M<sub>2</sub> &larr; O<sub>7</sub>   | `M2O7_LINE`  |
|M<sub>2</sub> &larr; P<sub>1</sub>   | `M2P1_LINE`  |
|M<sub>2</sub> &larr; P<sub>2</sub>   | `M2P2_LINE`  |
|M<sub>2</sub> &larr; P<sub>3</sub>   | `M2P3_LINE`  |
|M<sub>2</sub> &larr; P<sub>4</sub>   | `M2P4_LINE`  |
|M<sub>2</sub> &larr; P<sub>5</sub>   | `M2P5_LINE`  |
|M<sub>3</sub> &larr; M<sub>4</sub>   | `M3M4_LINE`  |
|M<sub>3</sub> &larr; M<sub>5</sub>   | `M3M5_LINE`  |
|M<sub>3</sub> &larr; N<sub>1</sub>   | `M3N1_LINE`  |
|M<sub>3</sub> &larr; N<sub>2</sub>   | `M3N2_LINE`  |
|M<sub>3</sub> &larr; N<sub>3</sub>   | `M3N3_LINE`  |
|M<sub>3</sub> &larr; N<sub>4</sub>   | `M3N4_LINE`  |
|M<sub>3</sub> &larr; N<sub>5</sub>   | `M3N5_LINE`  |
|M<sub>3</sub> &larr; N<sub>6</sub>   | `M3N6_LINE`  |
|M<sub>3</sub> &larr; N<sub>7</sub>   | `M3N7_LINE`  |
|M<sub>3</sub> &larr; O<sub>1</sub>   | `M3O1_LINE`  |
|M<sub>3</sub> &larr; O<sub>2</sub>   | `M3O2_LINE`  |
|M<sub>3</sub> &larr; O<sub>3</sub>   | `M3O3_LINE`  |
|M<sub>3</sub> &larr; O<sub>4</sub>   | `M3O4_LINE`  |
|M<sub>3</sub> &larr; O<sub>5</sub>   | `M3O5_LINE`  |
|M<sub>3</sub> &larr; O<sub>6</sub>   | `M3O6_LINE`  |
|M<sub>3</sub> &larr; O<sub>7</sub>   | `M3O7_LINE`  |
|M<sub>3</sub> &larr; P<sub>1</sub>   | `M3P1_LINE`  |
|M<sub>3</sub> &larr; P<sub>2</sub>   | `M3P2_LINE`  |
|M<sub>3</sub> &larr; P<sub>3</sub>   | `M3P3_LINE`  |
|M<sub>3</sub> &larr; P<sub>4</sub>   | `M3P4_LINE`  |
|M<sub>3</sub> &larr; P<sub>5</sub>   | `M3P5_LINE`  |
|M<sub>3</sub> &larr; Q<sub>1</sub>   | `M3Q1_LINE`  |
|M<sub>4</sub> &larr; M<sub>5</sub>   | `M4M5_LINE`  |
|M<sub>4</sub> &larr; N<sub>1</sub>   | `M4N1_LINE`  |
|M<sub>4</sub> &larr; N<sub>2</sub>   | `M4N2_LINE`  |
|M<sub>4</sub> &larr; N<sub>3</sub>   | `M4N3_LINE`  |
|M<sub>4</sub> &larr; N<sub>4</sub>   | `M4N4_LINE`  |
|M<sub>4</sub> &larr; N<sub>5</sub>   | `M4N5_LINE`  |
|M<sub>4</sub> &larr; N<sub>6</sub>   | `M4N6_LINE`  |
|M<sub>4</sub> &larr; N<sub>7</sub>   | `M4N7_LINE`  |
|M<sub>4</sub> &larr; O<sub>1</sub>   | `M4O1_LINE`  |
|M<sub>4</sub> &larr; O<sub>2</sub>   | `M4O2_LINE`  |
|M<sub>4</sub> &larr; O<sub>3</sub>   | `M4O3_LINE`  |
|M<sub>4</sub> &larr; O<sub>4</sub>   | `M4O4_LINE`  |
|M<sub>4</sub> &larr; O<sub>5</sub>   | `M4O5_LINE`  |
|M<sub>4</sub> &larr; O<sub>6</sub>   | `M4O6_LINE`  |
|M<sub>4</sub> &larr; O<sub>7</sub>   | `M4O7_LINE`  |
|M<sub>4</sub> &larr; P<sub>1</sub>   | `M4P1_LINE`  |
|M<sub>4</sub> &larr; P<sub>2</sub>   | `M4P2_LINE`  |
|M<sub>4</sub> &larr; P<sub>3</sub>   | `M4P3_LINE`  |
|M<sub>4</sub> &larr; P<sub>4</sub>   | `M4P4_LINE`  |
|M<sub>4</sub> &larr; P<sub>5</sub>   | `M4P5_LINE`  |
|M<sub>5</sub> &larr; N<sub>1</sub>   | `M5N1_LINE`  |
|M<sub>5</sub> &larr; N<sub>2</sub>   | `M5N2_LINE`  |
|M<sub>5</sub> &larr; N<sub>3</sub>   | `M5N3_LINE`  |
|M<sub>5</sub> &larr; N<sub>4</sub>   | `M5N4_LINE`  |
|M<sub>5</sub> &larr; N<sub>5</sub>   | `M5N5_LINE`  |
|M<sub>5</sub> &larr; N<sub>6</sub>   | `M5N6_LINE`  |
|M<sub>5</sub> &larr; N<sub>7</sub>   | `M5N7_LINE`  |
|M<sub>5</sub> &larr; O<sub>1</sub>   | `M5O1_LINE`  |
|M<sub>5</sub> &larr; O<sub>2</sub>   | `M5O2_LINE`  |
|M<sub>5</sub> &larr; O<sub>3</sub>   | `M5O3_LINE`  |
|M<sub>5</sub> &larr; O<sub>4</sub>   | `M5O4_LINE`  |
|M<sub>5</sub> &larr; O<sub>5</sub>   | `M5O5_LINE`  |
|M<sub>5</sub> &larr; O<sub>6</sub>   | `M5O6_LINE`  |
|M<sub>5</sub> &larr; O<sub>7</sub>   | `M5O7_LINE`  |
|M<sub>5</sub> &larr; P<sub>1</sub>   | `M5P1_LINE`  |
|M<sub>5</sub> &larr; P<sub>2</sub>   | `M5P2_LINE`  |
|M<sub>5</sub> &larr; P<sub>3</sub>   | `M5P3_LINE`  |
|M<sub>5</sub> &larr; P<sub>4</sub>   | `M5P4_LINE`  |
|M<sub>5</sub> &larr; P<sub>5</sub>   | `M5P5_LINE`  |
|N<sub>1</sub> &larr; N<sub>2</sub>   | `N1N2_LINE`  |
|N<sub>1</sub> &larr; N<sub>3</sub>   | `N1N3_LINE`  |
|N<sub>1</sub> &larr; N<sub>4</sub>   | `N1N4_LINE`  |
|N<sub>1</sub> &larr; N<sub>5</sub>   | `N1N5_LINE`  |
|N<sub>1</sub> &larr; N<sub>6</sub>   | `N1N6_LINE`  |
|N<sub>1</sub> &larr; N<sub>7</sub>   | `N1N7_LINE`  |
|N<sub>1</sub> &larr; O<sub>1</sub>   | `N1O1_LINE`  |
|N<sub>1</sub> &larr; O<sub>2</sub>   | `N1O2_LINE`  |
|N<sub>1</sub> &larr; O<sub>3</sub>   | `N1O3_LINE`  |
|N<sub>1</sub> &larr; O<sub>4</sub>   | `N1O4_LINE`  |
|N<sub>1</sub> &larr; O<sub>5</sub>   | `N1O5_LINE`  |
|N<sub>1</sub> &larr; O<sub>6</sub>   | `N1O6_LINE`  |
|N<sub>1</sub> &larr; O<sub>7</sub>   | `N1O7_LINE`  |
|N<sub>1</sub> &larr; P<sub>1</sub>   | `N1P1_LINE`  |
|N<sub>1</sub> &larr; P<sub>2</sub>   | `N1P2_LINE`  |
|N<sub>1</sub> &larr; P<sub>3</sub>   | `N1P3_LINE`  |
|N<sub>1</sub> &larr; P<sub>4</sub>   | `N1P4_LINE`  |
|N<sub>1</sub> &larr; P<sub>5</sub>   | `N1P5_LINE`  |
|N<sub>2</sub> &larr; N<sub>3</sub>   | `N2N3_LINE`  |
|N<sub>2</sub> &larr; N<sub>4</sub>   | `N2N4_LINE`  |
|N<sub>2</sub> &larr; N<sub>5</sub>   | `N2N5_LINE`  |
|N<sub>2</sub> &larr; N<sub>6</sub>   | `N2N6_LINE`  |
|N<sub>2</sub> &larr; N<sub>7</sub>   | `N2N7_LINE`  |
|N<sub>2</sub> &larr; O<sub>1</sub>   | `N2O1_LINE`  |
|N<sub>2</sub> &larr; O<sub>2</sub>   | `N2O2_LINE`  |
|N<sub>2</sub> &larr; O<sub>3</sub>   | `N2O3_LINE`  |
|N<sub>2</sub> &larr; O<sub>4</sub>   | `N2O4_LINE`  |
|N<sub>2</sub> &larr; O<sub>5</sub>   | `N2O5_LINE`  |
|N<sub>2</sub> &larr; O<sub>6</sub>   | `N2O6_LINE`  |
|N<sub>2</sub> &larr; O<sub>7</sub>   | `N2O7_LINE`  |
|N<sub>2</sub> &larr; P<sub>1</sub>   | `N2P1_LINE`  |
|N<sub>2</sub> &larr; P<sub>2</sub>   | `N2P2_LINE`  |
|N<sub>2</sub> &larr; P<sub>3</sub>   | `N2P3_LINE`  |
|N<sub>2</sub> &larr; P<sub>4</sub>   | `N2P4_LINE`  |
|N<sub>2</sub> &larr; P<sub>5</sub>   | `N2P5_LINE`  |
|N<sub>3</sub> &larr; N<sub>4</sub>   | `N3N4_LINE`  |
|N<sub>3</sub> &larr; N<sub>5</sub>   | `N3N5_LINE`  |
|N<sub>3</sub> &larr; N<sub>6</sub>   | `N3N6_LINE`  |
|N<sub>3</sub> &larr; N<sub>7</sub>   | `N3N7_LINE`  |
|N<sub>3</sub> &larr; O<sub>1</sub>   | `N3O1_LINE`  |
|N<sub>3</sub> &larr; O<sub>2</sub>   | `N3O2_LINE`  |
|N<sub>3</sub> &larr; O<sub>3</sub>   | `N3O3_LINE`  |
|N<sub>3</sub> &larr; O<sub>4</sub>   | `N3O4_LINE`  |
|N<sub>3</sub> &larr; O<sub>5</sub>   | `N3O5_LINE`  |
|N<sub>3</sub> &larr; O<sub>6</sub>   | `N3O6_LINE`  |
|N<sub>3</sub> &larr; O<sub>7</sub>   | `N3O7_LINE`  |
|N<sub>3</sub> &larr; P<sub>1</sub>   | `N3P1_LINE`  |
|N<sub>3</sub> &larr; P<sub>2</sub>   | `N3P2_LINE`  |
|N<sub>3</sub> &larr; P<sub>3</sub>   | `N3P3_LINE`  |
|N<sub>3</sub> &larr; P<sub>4</sub>   | `N3P4_LINE`  |
|N<sub>3</sub> &larr; P<sub>5</sub>   | `N3P5_LINE`  |
|N<sub>4</sub> &larr; N<sub>5</sub>   | `N4N5_LINE`  |
|N<sub>4</sub> &larr; N<sub>6</sub>   | `N4N6_LINE`  |
|N<sub>4</sub> &larr; N<sub>7</sub>   | `N4N7_LINE`  |
|N<sub>4</sub> &larr; O<sub>1</sub>   | `N4O1_LINE`  |
|N<sub>4</sub> &larr; O<sub>2</sub>   | `N4O2_LINE`  |
|N<sub>4</sub> &larr; O<sub>3</sub>   | `N4O3_LINE`  |
|N<sub>4</sub> &larr; O<sub>4</sub>   | `N4O4_LINE`  |
|N<sub>4</sub> &larr; O<sub>5</sub>   | `N4O5_LINE`  |
|N<sub>4</sub> &larr; O<sub>6</sub>   | `N4O6_LINE`  |
|N<sub>4</sub> &larr; O<sub>7</sub>   | `N4O7_LINE`  |
|N<sub>4</sub> &larr; P<sub>1</sub>   | `N4P1_LINE`  |
|N<sub>4</sub> &larr; P<sub>2</sub>   | `N4P2_LINE`  |
|N<sub>4</sub> &larr; P<sub>3</sub>   | `N4P3_LINE`  |
|N<sub>4</sub> &larr; P<sub>4</sub>   | `N4P4_LINE`  |
|N<sub>4</sub> &larr; P<sub>5</sub>   | `N4P5_LINE`  |
|N<sub>5</sub> &larr; N<sub>6</sub>   | `N5N6_LINE`  |
|N<sub>5</sub> &larr; N<sub>7</sub>   | `N5N7_LINE`  |
|N<sub>5</sub> &larr; O<sub>1</sub>   | `N5O1_LINE`  |
|N<sub>5</sub> &larr; O<sub>2</sub>   | `N5O2_LINE`  |
|N<sub>5</sub> &larr; O<sub>3</sub>   | `N5O3_LINE`  |
|N<sub>5</sub> &larr; O<sub>4</sub>   | `N5O4_LINE`  |
|N<sub>5</sub> &larr; O<sub>5</sub>   | `N5O5_LINE`  |
|N<sub>5</sub> &larr; O<sub>6</sub>   | `N5O6_LINE`  |
|N<sub>5</sub> &larr; O<sub>7</sub>   | `N5O7_LINE`  |
|N<sub>5</sub> &larr; P<sub>1</sub>   | `N5P1_LINE`  |
|N<sub>5</sub> &larr; P<sub>2</sub>   | `N5P2_LINE`  |
|N<sub>5</sub> &larr; P<sub>3</sub>   | `N5P3_LINE`  |
|N<sub>5</sub> &larr; P<sub>4</sub>   | `N5P4_LINE`  |
|N<sub>5</sub> &larr; P<sub>5</sub>   | `N5P5_LINE`  |
|N<sub>6</sub> &larr; N<sub>7</sub>   | `N6N7_LINE`  |
|N<sub>6</sub> &larr; O<sub>1</sub>   | `N6O1_LINE`  |
|N<sub>6</sub> &larr; O<sub>2</sub>   | `N6O2_LINE`  |
|N<sub>6</sub> &larr; O<sub>3</sub>   | `N6O3_LINE`  |
|N<sub>6</sub> &larr; O<sub>4</sub>   | `N6O4_LINE`  |
|N<sub>6</sub> &larr; O<sub>5</sub>   | `N6O5_LINE`  |
|N<sub>6</sub> &larr; O<sub>6</sub>   | `N6O6_LINE`  |
|N<sub>6</sub> &larr; O<sub>7</sub>   | `N6O7_LINE`  |
|N<sub>6</sub> &larr; P<sub>1</sub>   | `N6P1_LINE`  |
|N<sub>6</sub> &larr; P<sub>2</sub>   | `N6P2_LINE`  |
|N<sub>6</sub> &larr; P<sub>3</sub>   | `N6P3_LINE`  |
|N<sub>6</sub> &larr; P<sub>4</sub>   | `N6P4_LINE`  |
|N<sub>6</sub> &larr; P<sub>5</sub>   | `N6P5_LINE`  |
|N<sub>7</sub> &larr; O<sub>1</sub>   | `N7O1_LINE`  |
|N<sub>7</sub> &larr; O<sub>2</sub>   | `N7O2_LINE`  |
|N<sub>7</sub> &larr; O<sub>3</sub>   | `N7O3_LINE`  |
|N<sub>7</sub> &larr; O<sub>4</sub>   | `N7O4_LINE`  |
|N<sub>7</sub> &larr; O<sub>5</sub>   | `N7O5_LINE`  |
|N<sub>7</sub> &larr; O<sub>6</sub>   | `N7O6_LINE`  |
|N<sub>7</sub> &larr; O<sub>7</sub>   | `N7O7_LINE`  |
|N<sub>7</sub> &larr; P<sub>1</sub>   | `N7P1_LINE`  |
|N<sub>7</sub> &larr; P<sub>2</sub>   | `N7P2_LINE`  |
|N<sub>7</sub> &larr; P<sub>3</sub>   | `N7P3_LINE`  |
|N<sub>7</sub> &larr; P<sub>4</sub>   | `N7P4_LINE`  |
|N<sub>7</sub> &larr; P<sub>5</sub>   | `N7P5_LINE`  |
|O<sub>1</sub> &larr; O<sub>2</sub>   | `O1O2_LINE`  |
|O<sub>1</sub> &larr; O<sub>3</sub>   | `O1O3_LINE`  |
|O<sub>1</sub> &larr; O<sub>4</sub>   | `O1O4_LINE`  |
|O<sub>1</sub> &larr; O<sub>5</sub>   | `O1O5_LINE`  |
|O<sub>1</sub> &larr; O<sub>6</sub>   | `O1O6_LINE`  |
|O<sub>1</sub> &larr; O<sub>7</sub>   | `O1O7_LINE`  |
|O<sub>1</sub> &larr; P<sub>1</sub>   | `O1P1_LINE`  |
|O<sub>1</sub> &larr; P<sub>2</sub>   | `O1P2_LINE`  |
|O<sub>1</sub> &larr; P<sub>3</sub>   | `O1P3_LINE`  |
|O<sub>1</sub> &larr; P<sub>4</sub>   | `O1P4_LINE`  |
|O<sub>1</sub> &larr; P<sub>5</sub>   | `O1P5_LINE`  |
|O<sub>2</sub> &larr; O<sub>3</sub>   | `O2O3_LINE`  |
|O<sub>2</sub> &larr; O<sub>4</sub>   | `O2O4_LINE`  |
|O<sub>2</sub> &larr; O<sub>5</sub>   | `O2O5_LINE`  |
|O<sub>2</sub> &larr; O<sub>6</sub>   | `O2O6_LINE`  |
|O<sub>2</sub> &larr; O<sub>7</sub>   | `O2O7_LINE`  |
|O<sub>2</sub> &larr; P<sub>1</sub>   | `O2P1_LINE`  |
|O<sub>2</sub> &larr; P<sub>2</sub>   | `O2P2_LINE`  |
|O<sub>2</sub> &larr; P<sub>3</sub>   | `O2P3_LINE`  |
|O<sub>2</sub> &larr; P<sub>4</sub>   | `O2P4_LINE`  |
|O<sub>2</sub> &larr; P<sub>5</sub>   | `O2P5_LINE`  |
|O<sub>3</sub> &larr; O<sub>4</sub>   | `O3O4_LINE`  |
|O<sub>3</sub> &larr; O<sub>5</sub>   | `O3O5_LINE`  |
|O<sub>3</sub> &larr; O<sub>6</sub>   | `O3O6_LINE`  |
|O<sub>3</sub> &larr; O<sub>7</sub>   | `O3O7_LINE`  |
|O<sub>3</sub> &larr; P<sub>1</sub>   | `O3P1_LINE`  |
|O<sub>3</sub> &larr; P<sub>2</sub>   | `O3P2_LINE`  |
|O<sub>3</sub> &larr; P<sub>3</sub>   | `O3P3_LINE`  |
|O<sub>3</sub> &larr; P<sub>4</sub>   | `O3P4_LINE`  |
|O<sub>3</sub> &larr; P<sub>5</sub>   | `O3P5_LINE`  |
|O<sub>4</sub> &larr; O<sub>5</sub>   | `O4O5_LINE`  |
|O<sub>4</sub> &larr; O<sub>6</sub>   | `O4O6_LINE`  |
|O<sub>4</sub> &larr; O<sub>7</sub>   | `O4O7_LINE`  |
|O<sub>4</sub> &larr; P<sub>1</sub>   | `O4P1_LINE`  |
|O<sub>4</sub> &larr; P<sub>2</sub>   | `O4P2_LINE`  |
|O<sub>4</sub> &larr; P<sub>3</sub>   | `O4P3_LINE`  |
|O<sub>4</sub> &larr; P<sub>4</sub>   | `O4P4_LINE`  |
|O<sub>4</sub> &larr; P<sub>5</sub>   | `O4P5_LINE`  |
|O<sub>5</sub> &larr; O<sub>6</sub>   | `O5O6_LINE`  |
|O<sub>5</sub> &larr; O<sub>7</sub>   | `O5O7_LINE`  |
|O<sub>5</sub> &larr; P<sub>1</sub>   | `O5P1_LINE`  |
|O<sub>5</sub> &larr; P<sub>2</sub>   | `O5P2_LINE`  |
|O<sub>5</sub> &larr; P<sub>3</sub>   | `O5P3_LINE`  |
|O<sub>5</sub> &larr; P<sub>4</sub>   | `O5P4_LINE`  |
|O<sub>5</sub> &larr; P<sub>5</sub>   | `O5P5_LINE`  |
|O<sub>6</sub> &larr; O<sub>7</sub>   | `O6O7_LINE`  |
|O<sub>6</sub> &larr; P<sub>4</sub>   | `O6P4_LINE`  |
|O<sub>6</sub> &larr; P<sub>5</sub>   | `O6P5_LINE`  |
|O<sub>7</sub> &larr; P<sub>4</sub>   | `O7P4_LINE`  |
|O<sub>7</sub> &larr; P<sub>5</sub>   | `O7P5_LINE`  |
|P<sub>1</sub> &larr; P<sub>2</sub>   | `P1P2_LINE`  |
|P<sub>1</sub> &larr; P<sub>3</sub>   | `P1P3_LINE`  |
|P<sub>1</sub> &larr; P<sub>4</sub>   | `P1P4_LINE`  |
|P<sub>1</sub> &larr; P<sub>5</sub>   | `P1P5_LINE`  |
|P<sub>2</sub> &larr; P<sub>3</sub>   | `P2P3_LINE`  |
|P<sub>2</sub> &larr; P<sub>4</sub>   | `P2P4_LINE`  |
|P<sub>2</sub> &larr; P<sub>5</sub>   | `P2P5_LINE`  |
|P<sub>3</sub> &larr; P<sub>4</sub>   | `P3P4_LINE`  |
|P<sub>3</sub> &larr; P<sub>5</sub>   | `P3P5_LINE`  |

### Siegbahn X-ray fluorescence line macros

The following table contains the Siegbahn macros: these are all mapped to a corresponding IUPAC macro from the previous table.

| Siegbahn notation | Siegbahn macro | IUPAC macro |
|-------------------|----------------|------------:|
| K<sub>α1</sub> | `KA1_LINE` | `KL3_LINE`|
| K<sub>α2</sub> | `KA2_LINE` | `KL2_LINE`|
| K<sub>α3</sub> | `KA3_LINE` | `KL1_LINE`|
| K<sub>β1</sub> | `KB1_LINE` | `KM3_LINE`|
| K<sub>β2</sub> | `KB2_LINE` | `KN3_LINE`|
| K<sub>β3</sub> | `KB3_LINE` | `KM2_LINE`|
| K<sub>β4</sub> | `KB4_LINE` | `KN5_LINE`|
| K<sub>β5</sub> | `KB5_LINE` | `KM5_LINE`|
| L<sub>α1</sub> | `LA1_LINE` | `L3M5_LINE`|
| L<sub>α2</sub> | `LA2_LINE` | `L3M4_LINE`|
| L<sub>β1</sub> | `LB1_LINE` | `L2M4_LINE`|
| L<sub>β2</sub> | `LB2_LINE` | `L3N5_LINE`|
| L<sub>β3</sub> | `LB3_LINE` | `L1M3_LINE`|
| L<sub>β4</sub> | `LB4_LINE` | `L1M2_LINE`|
| L<sub>β5</sub> | `LB5_LINE` | `L3O45_LINE`|
| L<sub>β6</sub> | `LB6_LINE` | `L3N1_LINE`|
| L<sub>β7</sub> | `LB7_LINE` | `L3O1_LINE`|
| L<sub>β9</sub> | `LB9_LINE` | `L1M5_LINE`|
| L<sub>β10</sub> | `LB10_LINE` | `L1M4_LINE`|
| L<sub>β15</sub> | `LB15_LINE` | `L3N4_LINE`|
| L<sub>β17</sub> | `LB17_LINE` | `L2M3_LINE`|
| L<sub>γ1</sub> | `LG1_LINE` | `L2N4_LINE`|
| L<sub>γ2</sub> | `LG2_LINE` | `L1N2_LINE`|
| L<sub>γ3</sub> | `LG3_LINE` | `L1N3_LINE`|
| L<sub>γ4</sub> | `LG4_LINE` | `L1O3_LINE`|
| L<sub>γ5</sub> | `LG5_LINE` | `L2N1_LINE`|
| L<sub>γ6</sub> | `LG6_LINE` | `L2O4_LINE`|
| L<sub>γ8</sub> | `LG8_LINE` | `L2O1_LINE`|
| L<sub>η</sub> | `LE_LINE` | `L2M1_LINE`|
| L<sub>h</sub> | `LH_LINE` | `L2M1_LINE`|
| L<sub>l</sub> | `LL_LINE` | `L3M1_LINE`|
| L<sub>s</sub> | `LS_LINE` | `L3M3_LINE`|
| L<sub>t</sub> | `LT_LINE` | `L3M2_LINE`|
| L<sub>u</sub> | `LU_LINE` | `L3N6_LINE`|
| L<sub>v</sub> | `LV_LINE` | `L2N6_LINE`|
| M<sub>α1</sub> | `MA1_LINE` | `M5N7_LINE`|
| M<sub>α2</sub> | `MA2_LINE` | `M5N6_LINE`|
| M<sub>β</sub> | `MB_LINE` | `M4N6_LINE`|
| M<sub>γ</sub> | `MG_LINE` | `M3N5_LINE`|

### Obsolete X-ray fluorescence macros

The following macros based on the Siegbahn notation are presented here strictly for the sake of completeness: though it is quite unlikely that they will be removed in future versions, their usage is deprecated. Since they refer to groups of lines you will up receiving values that are calculated as averages or sums over a number of individual lines, which may not have an obvious counterpart in experimental data.

|  Siegbahn notation | Obsolete macro |
|--------------------|---------------:|
| K<sub>α</sub>  | `KA_LINE` |
| K<sub>β</sub>  | `KB_LINE` | 
| L<sub>α</sub>  | `LA_LINE` |
| L<sub>β</sub>  | `LB_LINE` | 

## Shell macros

These macros denote X-ray levels ('shells') conforming with the many-electron description of electronic structure as is commonly used in X-ray spectrometry. They are used in the `CS_Photo_Partial`, `FluorYield`, `AugerYield`, `EdgeEnergy`, `JumpFactor`, `AtomicLevelWidth`, `ComptonProfile_Partial` and `ElectronConfig`.

| Level | Electron configuration | Shell macro |
|-------|:----------------------:|------------:|
| K | 1s<sup>-1</sup> | `K_SHELL` |
| L<sub>1</sub> | 2s<sup>-1</sup> | `L1_SHELL` |
| L<sub>2</sub> | 2p<sub>1/2</sub><sup>-1</sup> | `L2_SHELL` |
| L<sub>3</sub> | 2p<sub>3/2</sub><sup>-1</sup> | `L3_SHELL` |
| M<sub>1</sub> | 3s<sup>-1</sup> | `M1_SHELL` |
| M<sub>2</sub> | 3p<sub>1/2</sub><sup>-1</sup> | `M2_SHELL` |
| M<sub>3</sub> | 3p<sub>3/2</sub><sup>-1</sup> | `M3_SHELL` |
| M<sub>4</sub> | 3d<sub>3/2</sub><sup>-1</sup> | `M4_SHELL` |
| M<sub>5</sub> | 3d<sub>5/2</sub><sup>-1</sup> | `M5_SHELL` |
| N<sub>1</sub> | 4s<sup>-1</sup> | `N1_SHELL` |
| N<sub>2</sub> | 4p<sub>1/2</sub><sup>-1</sup> | `N2_SHELL` |
| N<sub>3</sub> | 4p<sub>3/2</sub><sup>-1</sup> | `N3_SHELL` |
| N<sub>4</sub> | 4d<sub>3/2</sub><sup>-1</sup> | `N4_SHELL` |
| N<sub>5</sub> | 4d<sub>5/2</sub><sup>-1</sup> | `N5_SHELL` |
| N<sub>6</sub> | 4f<sub>5/2</sub><sup>-1</sup> | `N6_SHELL` |
| N<sub>7</sub> | 4f<sub>7/2</sub><sup>-1</sup> | `N7_SHELL` |
| O<sub>1</sub> | 5s<sup>-1</sup> | `O1_SHELL` |
| O<sub>2</sub> | 5p<sub>1/2</sub><sup>-1</sup> | `O2_SHELL` |
| O<sub>3</sub> | 5p<sub>3/2</sub><sup>-1</sup> | `O3_SHELL` |
| O<sub>4</sub> | 5d<sub>3/2</sub><sup>-1</sup> | `O4_SHELL` |
| O<sub>5</sub> | 5d<sub>5/2</sub><sup>-1</sup> | `O5_SHELL` |
| O<sub>6</sub> | 5f<sub>5/2</sub><sup>-1</sup> | `O6_SHELL` |
| O<sub>7</sub> | 5f<sub>7/2</sub><sup>-1</sup> | `O7_SHELL` |
| P<sub>1</sub> | 6s<sup>-1</sup> | `P1_SHELL` |
| P<sub>2</sub> | 6p<sub>1/2</sub><sup>-1</sup> | `P2_SHELL` |
| P<sub>3</sub> | 6p<sub>3/2</sub><sup>-1</sup> | `P3_SHELL` |
| P<sub>4</sub> | 6d<sub>3/2</sub><sup>-1</sup> | `P4_SHELL` |
| P<sub>5</sub> | 6d<sub>5/2</sub><sup>-1</sup> | `P5_SHELL` |
| Q<sub>1</sub> | 7s<sup>-1</sup> | `Q1_SHELL` |
| Q<sub>2</sub> | 7p<sub>1/2</sub><sup>-1</sup> | `Q2_SHELL` |
| Q<sub>3</sub> | 7p<sub>3/2</sub><sup>-1</sup> | `Q3_SHELL` |

## Coster-Kronig transition macros

The following macros are used to select a specific Coster-Kronig (CK) transition with the `CosKronTransProb` function. Currently we are only supporting L- and M-shell CK transitions.

| Transition | CK macro |
|------------|----------|
| L<sub>1</sub> &larr; L<sub>2</sub> | `FL12_TRANS` |
| L<sub>1</sub> &larr; L<sub>3</sub> | `FL13_TRANS` |
| L<sub>2</sub> &larr; L<sub>3</sub> | `FL23_TRANS` |
| M<sub>1</sub> &larr; M<sub>2</sub> | `FM12_TRANS` |
| M<sub>1</sub> &larr; M<sub>3</sub> | `FM13_TRANS` |
| M<sub>1</sub> &larr; M<sub>4</sub> | `FM14_TRANS` |
| M<sub>1</sub> &larr; M<sub>5</sub> | `FM15_TRANS` |
| M<sub>2</sub> &larr; M<sub>3</sub> | `FM23_TRANS` |
| M<sub>2</sub> &larr; M<sub>4</sub> | `FM24_TRANS` |
| M<sub>2</sub> &larr; M<sub>5</sub> | `FM25_TRANS` |
| M<sub>3</sub> &larr; M<sub>4</sub> | `FM34_TRANS` |
| M<sub>3</sub> &larr; M<sub>5</sub> | `FM35_TRANS` |
| M<sub>4</sub> &larr; M<sub>5</sub> | `FM45_TRANS` |

## Auger transition macros

The `AugerRate` function requires one of the following macros as argument. Some of these macros (e.g. `L2_L3M1_AUGER`) correspond to Coster-Kronig transitions (a special case of the Auger effect), these will return zero. This list contains only those transitions that are relevant for X-ray fluorescence production involving the K-, L- and M-shells: do not expect to find macros like `K_N2O3_AUGER` although these Auger transitions certainly exist!

| Excited shell | Ionized shells | Auger macro |
|:-------------:|:--------------:|------------:|
| K | L<sub>1</sub> & L<sub>1</sub> | `K_L1L1_AUGER` |   
| K | L<sub>1</sub> & L<sub>2</sub> | `K_L1L2_AUGER` |   
| K | L<sub>1</sub> & L<sub>3</sub> | `K_L1L3_AUGER` |   
| K | L<sub>1</sub> & M<sub>1</sub> | `K_L1M1_AUGER` |   
| K | L<sub>1</sub> & M<sub>2</sub> | `K_L1M2_AUGER` |   
| K | L<sub>1</sub> & M<sub>3</sub> | `K_L1M3_AUGER` |   
| K | L<sub>1</sub> & M<sub>4</sub> | `K_L1M4_AUGER` |   
| K | L<sub>1</sub> & M<sub>5</sub> | `K_L1M5_AUGER` |   
| K | L<sub>1</sub> & N<sub>1</sub> | `K_L1N1_AUGER` |   
| K | L<sub>1</sub> & N<sub>2</sub> | `K_L1N2_AUGER` |   
| K | L<sub>1</sub> & N<sub>3</sub> | `K_L1N3_AUGER` |  
| K | L<sub>1</sub> & N<sub>4</sub> | `K_L1N4_AUGER` |  
| K | L<sub>1</sub> & N<sub>5</sub> | `K_L1N5_AUGER` |  
| K | L<sub>1</sub> & N<sub>6</sub> | `K_L1N6_AUGER` |  
| K | L<sub>1</sub> & N<sub>7</sub> | `K_L1N7_AUGER` |  
| K | L<sub>1</sub> & O<sub>1</sub> | `K_L1O1_AUGER` |  
| K | L<sub>1</sub> & O<sub>2</sub> | `K_L1O2_AUGER` |  
| K | L<sub>1</sub> & O<sub>3</sub> | `K_L1O3_AUGER` |  
| K | L<sub>1</sub> & O<sub>4</sub> | `K_L1O4_AUGER` |  
| K | L<sub>1</sub> & O<sub>5</sub> | `K_L1O5_AUGER` |  
| K | L<sub>1</sub> & O<sub>6</sub> | `K_L1O6_AUGER` |  
| K | L<sub>1</sub> & O<sub>7</sub> | `K_L1O7_AUGER` |  
| K | L<sub>1</sub> & P<sub>1</sub> | `K_L1P1_AUGER` |  
| K | L<sub>1</sub> & P<sub>2</sub> | `K_L1P2_AUGER` |  
| K | L<sub>1</sub> & P<sub>3</sub> | `K_L1P3_AUGER` |  
| K | L<sub>1</sub> & P<sub>4</sub> | `K_L1P4_AUGER` |  
| K | L<sub>1</sub> & P<sub>5</sub> | `K_L1P5_AUGER` |  
| K | L<sub>1</sub> & Q<sub>1</sub> | `K_L1Q1_AUGER` |  
| K | L<sub>1</sub> & Q<sub>2</sub> | `K_L1Q2_AUGER` |  
| K | L<sub>1</sub> & Q<sub>3</sub> | `K_L1Q3_AUGER` |  
| K | L<sub>2</sub> & L<sub>2</sub> | `K_L2L2_AUGER` |  
| K | L<sub>2</sub> & L<sub>3</sub> | `K_L2L3_AUGER` |  
| K | L<sub>2</sub> & M<sub>1</sub> | `K_L2M1_AUGER` |  
| K | L<sub>2</sub> & M<sub>2</sub> | `K_L2M2_AUGER` |  
| K | L<sub>2</sub> & M<sub>3</sub> | `K_L2M3_AUGER` |  
| K | L<sub>2</sub> & M<sub>4</sub> | `K_L2M4_AUGER` |  
| K | L<sub>2</sub> & M<sub>5</sub> | `K_L2M5_AUGER` |  
| K | L<sub>2</sub> & N<sub>1</sub> | `K_L2N1_AUGER` |  
| K | L<sub>2</sub> & N<sub>2</sub> | `K_L2N2_AUGER` |  
| K | L<sub>2</sub> & N<sub>3</sub> | `K_L2N3_AUGER` |  
| K | L<sub>2</sub> & N<sub>4</sub> | `K_L2N4_AUGER` |  
| K | L<sub>2</sub> & N<sub>5</sub> | `K_L2N5_AUGER` |  
| K | L<sub>2</sub> & N<sub>6</sub> | `K_L2N6_AUGER` |  
| K | L<sub>2</sub> & N<sub>7</sub> | `K_L2N7_AUGER` |  
| K | L<sub>2</sub> & O<sub>1</sub> | `K_L2O1_AUGER` |  
| K | L<sub>2</sub> & O<sub>2</sub> | `K_L2O2_AUGER` |  
| K | L<sub>2</sub> & O<sub>3</sub> | `K_L2O3_AUGER` |  
| K | L<sub>2</sub> & O<sub>4</sub> | `K_L2O4_AUGER` |  
| K | L<sub>2</sub> & O<sub>5</sub> | `K_L2O5_AUGER` |  
| K | L<sub>2</sub> & O<sub>6</sub> | `K_L2O6_AUGER` |  
| K | L<sub>2</sub> & O<sub>7</sub> | `K_L2O7_AUGER` |  
| K | L<sub>2</sub> & P<sub>1</sub> | `K_L2P1_AUGER` |  
| K | L<sub>2</sub> & P<sub>2</sub> | `K_L2P2_AUGER` |  
| K | L<sub>2</sub> & P<sub>3</sub> | `K_L2P3_AUGER` |  
| K | L<sub>2</sub> & P<sub>4</sub> | `K_L2P4_AUGER` |  
| K | L<sub>2</sub> & P<sub>5</sub> | `K_L2P5_AUGER` |  
| K | L<sub>2</sub> & Q<sub>1</sub> | `K_L2Q1_AUGER` |  
| K | L<sub>2</sub> & Q<sub>2</sub> | `K_L2Q2_AUGER` |  
| K | L<sub>2</sub> & Q<sub>3</sub> | `K_L2Q3_AUGER` |  
| K | L<sub>3</sub> & L<sub>3</sub> | `K_L3L3_AUGER` |  
| K | L<sub>3</sub> & M<sub>1</sub> | `K_L3M1_AUGER` |  
| K | L<sub>3</sub> & M<sub>2</sub> | `K_L3M2_AUGER` |  
| K | L<sub>3</sub> & M<sub>3</sub> | `K_L3M3_AUGER` |  
| K | L<sub>3</sub> & M<sub>4</sub> | `K_L3M4_AUGER` |  
| K | L<sub>3</sub> & M<sub>5</sub> | `K_L3M5_AUGER` |  
| K | L<sub>3</sub> & N<sub>1</sub> | `K_L3N1_AUGER` |  
| K | L<sub>3</sub> & N<sub>2</sub> | `K_L3N2_AUGER` |  
| K | L<sub>3</sub> & N<sub>3</sub> | `K_L3N3_AUGER` |  
| K | L<sub>3</sub> & N<sub>4</sub> | `K_L3N4_AUGER` |  
| K | L<sub>3</sub> & N<sub>5</sub> | `K_L3N5_AUGER` |  
| K | L<sub>3</sub> & N<sub>6</sub> | `K_L3N6_AUGER` |  
| K | L<sub>3</sub> & N<sub>7</sub> | `K_L3N7_AUGER` |  
| K | L<sub>3</sub> & O<sub>1</sub> | `K_L3O1_AUGER` |  
| K | L<sub>3</sub> & O<sub>2</sub> | `K_L3O2_AUGER` |  
| K | L<sub>3</sub> & O<sub>3</sub> | `K_L3O3_AUGER` |  
| K | L<sub>3</sub> & O<sub>4</sub> | `K_L3O4_AUGER` |  
| K | L<sub>3</sub> & O<sub>5</sub> | `K_L3O5_AUGER` |  
| K | L<sub>3</sub> & O<sub>6</sub> | `K_L3O6_AUGER` |  
| K | L<sub>3</sub> & O<sub>7</sub> | `K_L3O7_AUGER` |  
| K | L<sub>3</sub> & P<sub>1</sub> | `K_L3P1_AUGER` |  
| K | L<sub>3</sub> & P<sub>2</sub> | `K_L3P2_AUGER` |  
| K | L<sub>3</sub> & P<sub>3</sub> | `K_L3P3_AUGER` |  
| K | L<sub>3</sub> & P<sub>4</sub> | `K_L3P4_AUGER` |  
| K | L<sub>3</sub> & P<sub>5</sub> | `K_L3P5_AUGER` |  
| K | L<sub>3</sub> & Q<sub>1</sub> | `K_L3Q1_AUGER` |  
| K | L<sub>3</sub> & Q<sub>2</sub> | `K_L3Q2_AUGER` |  
| K | L<sub>3</sub> & Q<sub>3</sub> | `K_L3Q3_AUGER` |  
| K | M<sub>1</sub> & M<sub>1</sub> | `K_M1M1_AUGER` |  
| K | M<sub>1</sub> & M<sub>2</sub> | `K_M1M2_AUGER` |  
| K | M<sub>1</sub> & M<sub>3</sub> | `K_M1M3_AUGER` |  
| K | M<sub>1</sub> & M<sub>4</sub> | `K_M1M4_AUGER` |  
| K | M<sub>1</sub> & M<sub>5</sub> | `K_M1M5_AUGER` |  
| K | M<sub>1</sub> & N<sub>1</sub> | `K_M1N1_AUGER` |  
| K | M<sub>1</sub> & N<sub>2</sub> | `K_M1N2_AUGER` |  
| K | M<sub>1</sub> & N<sub>3</sub> | `K_M1N3_AUGER` | 
| K | M<sub>1</sub> & N<sub>4</sub> | `K_M1N4_AUGER` | 
| K | M<sub>1</sub> & N<sub>5</sub> | `K_M1N5_AUGER` | 
| K | M<sub>1</sub> & N<sub>6</sub> | `K_M1N6_AUGER` | 
| K | M<sub>1</sub> & N<sub>7</sub> | `K_M1N7_AUGER` | 
| K | M<sub>1</sub> & O<sub>1</sub> | `K_M1O1_AUGER` | 
| K | M<sub>1</sub> & O<sub>2</sub> | `K_M1O2_AUGER` | 
| K | M<sub>1</sub> & O<sub>3</sub> | `K_M1O3_AUGER` | 
| K | M<sub>1</sub> & O<sub>4</sub> | `K_M1O4_AUGER` | 
| K | M<sub>1</sub> & O<sub>5</sub> | `K_M1O5_AUGER` | 
| K | M<sub>1</sub> & O<sub>6</sub> | `K_M1O6_AUGER` | 
| K | M<sub>1</sub> & O<sub>7</sub> | `K_M1O7_AUGER` | 
| K | M<sub>1</sub> & P<sub>1</sub> | `K_M1P1_AUGER` | 
| K | M<sub>1</sub> & P<sub>2</sub> | `K_M1P2_AUGER` | 
| K | M<sub>1</sub> & P<sub>3</sub> | `K_M1P3_AUGER` | 
| K | M<sub>1</sub> & P<sub>4</sub> | `K_M1P4_AUGER` | 
| K | M<sub>1</sub> & P<sub>5</sub> | `K_M1P5_AUGER` | 
| K | M<sub>1</sub> & Q<sub>1</sub> | `K_M1Q1_AUGER` | 
| K | M<sub>1</sub> & Q<sub>2</sub> | `K_M1Q2_AUGER` | 
| K | M<sub>1</sub> & Q<sub>3</sub> | `K_M1Q3_AUGER` | 
| K | M<sub>2</sub> & M<sub>2</sub> | `K_M2M2_AUGER` | 
| K | M<sub>2</sub> & M<sub>3</sub> | `K_M2M3_AUGER` | 
| K | M<sub>2</sub> & M<sub>4</sub> | `K_M2M4_AUGER` | 
| K | M<sub>2</sub> & M<sub>5</sub> | `K_M2M5_AUGER` | 
| K | M<sub>2</sub> & N<sub>1</sub> | `K_M2N1_AUGER` | 
| K | M<sub>2</sub> & N<sub>2</sub> | `K_M2N2_AUGER` | 
| K | M<sub>2</sub> & N<sub>3</sub> | `K_M2N3_AUGER` | 
| K | M<sub>2</sub> & N<sub>4</sub> | `K_M2N4_AUGER` | 
| K | M<sub>2</sub> & N<sub>5</sub> | `K_M2N5_AUGER` | 
| K | M<sub>2</sub> & N<sub>6</sub> | `K_M2N6_AUGER` | 
| K | M<sub>2</sub> & N<sub>7</sub> | `K_M2N7_AUGER` | 
| K | M<sub>2</sub> & O<sub>1</sub> | `K_M2O1_AUGER` | 
| K | M<sub>2</sub> & O<sub>2</sub> | `K_M2O2_AUGER` | 
| K | M<sub>2</sub> & O<sub>3</sub> | `K_M2O3_AUGER` | 
| K | M<sub>2</sub> & O<sub>4</sub> | `K_M2O4_AUGER` | 
| K | M<sub>2</sub> & O<sub>5</sub> | `K_M2O5_AUGER` | 
| K | M<sub>2</sub> & O<sub>6</sub> | `K_M2O6_AUGER` | 
| K | M<sub>2</sub> & O<sub>7</sub> | `K_M2O7_AUGER` | 
| K | M<sub>2</sub> & P<sub>1</sub> | `K_M2P1_AUGER` | 
| K | M<sub>2</sub> & P<sub>2</sub> | `K_M2P2_AUGER` | 
| K | M<sub>2</sub> & P<sub>3</sub> | `K_M2P3_AUGER` | 
| K | M<sub>2</sub> & P<sub>4</sub> | `K_M2P4_AUGER` | 
| K | M<sub>2</sub> & P<sub>5</sub> | `K_M2P5_AUGER` | 
| K | M<sub>2</sub> & Q<sub>1</sub> | `K_M2Q1_AUGER` | 
| K | M<sub>2</sub> & Q<sub>2</sub> | `K_M2Q2_AUGER` | 
| K | M<sub>2</sub> & Q<sub>3</sub> | `K_M2Q3_AUGER` | 
| K | M<sub>3</sub> & M<sub>3</sub> | `K_M3M3_AUGER` | 
| K | M<sub>3</sub> & M<sub>4</sub> | `K_M3M4_AUGER` | 
| K | M<sub>3</sub> & M<sub>5</sub> | `K_M3M5_AUGER` | 
| K | M<sub>3</sub> & N<sub>1</sub> | `K_M3N1_AUGER` | 
| K | M<sub>3</sub> & N<sub>2</sub> | `K_M3N2_AUGER` | 
| K | M<sub>3</sub> & N<sub>3</sub> | `K_M3N3_AUGER` | 
| K | M<sub>3</sub> & N<sub>4</sub> | `K_M3N4_AUGER` | 
| K | M<sub>3</sub> & N<sub>5</sub> | `K_M3N5_AUGER` | 
| K | M<sub>3</sub> & N<sub>6</sub> | `K_M3N6_AUGER` | 
| K | M<sub>3</sub> & N<sub>7</sub> | `K_M3N7_AUGER` | 
| K | M<sub>3</sub> & O<sub>1</sub> | `K_M3O1_AUGER` | 
| K | M<sub>3</sub> & O<sub>2</sub> | `K_M3O2_AUGER` | 
| K | M<sub>3</sub> & O<sub>3</sub> | `K_M3O3_AUGER` | 
| K | M<sub>3</sub> & O<sub>4</sub> | `K_M3O4_AUGER` | 
| K | M<sub>3</sub> & O<sub>5</sub> | `K_M3O5_AUGER` | 
| K | M<sub>3</sub> & O<sub>6</sub> | `K_M3O6_AUGER` | 
| K | M<sub>3</sub> & O<sub>7</sub> | `K_M3O7_AUGER` | 
| K | M<sub>3</sub> & P<sub>1</sub> | `K_M3P1_AUGER` | 
| K | M<sub>3</sub> & P<sub>2</sub> | `K_M3P2_AUGER` | 
| K | M<sub>3</sub> & P<sub>3</sub> | `K_M3P3_AUGER` | 
| K | M<sub>3</sub> & P<sub>4</sub> | `K_M3P4_AUGER` | 
| K | M<sub>3</sub> & P<sub>5</sub> | `K_M3P5_AUGER` | 
| K | M<sub>3</sub> & Q<sub>1</sub> | `K_M3Q1_AUGER` | 
| K | M<sub>3</sub> & Q<sub>2</sub> | `K_M3Q2_AUGER` | 
| K | M<sub>3</sub> & Q<sub>3</sub> | `K_M3Q3_AUGER` | 
| K | M<sub>4</sub> & M<sub>4</sub> | `K_M4M4_AUGER` | 
| K | M<sub>4</sub> & M<sub>5</sub> | `K_M4M5_AUGER` | 
| K | M<sub>4</sub> & N<sub>1</sub> | `K_M4N1_AUGER` | 
| K | M<sub>4</sub> & N<sub>2</sub> | `K_M4N2_AUGER` | 
| K | M<sub>4</sub> & N<sub>3</sub> | `K_M4N3_AUGER` | 
| K | M<sub>4</sub> & N<sub>4</sub> | `K_M4N4_AUGER` | 
| K | M<sub>4</sub> & N<sub>5</sub> | `K_M4N5_AUGER` | 
| K | M<sub>4</sub> & N<sub>6</sub> | `K_M4N6_AUGER` | 
| K | M<sub>4</sub> & N<sub>7</sub> | `K_M4N7_AUGER` | 
| K | M<sub>4</sub> & O<sub>1</sub> | `K_M4O1_AUGER` | 
| K | M<sub>4</sub> & O<sub>2</sub> | `K_M4O2_AUGER` | 
| K | M<sub>4</sub> & O<sub>3</sub> | `K_M4O3_AUGER` | 
| K | M<sub>4</sub> & O<sub>4</sub> | `K_M4O4_AUGER` | 
| K | M<sub>4</sub> & O<sub>5</sub> | `K_M4O5_AUGER` | 
| K | M<sub>4</sub> & O<sub>6</sub> | `K_M4O6_AUGER` | 
| K | M<sub>4</sub> & O<sub>7</sub> | `K_M4O7_AUGER` | 
| K | M<sub>4</sub> & P<sub>1</sub> | `K_M4P1_AUGER` | 
| K | M<sub>4</sub> & P<sub>2</sub> | `K_M4P2_AUGER` | 
| K | M<sub>4</sub> & P<sub>3</sub> | `K_M4P3_AUGER` | 
| K | M<sub>4</sub> & P<sub>4</sub> | `K_M4P4_AUGER` | 
| K | M<sub>4</sub> & P<sub>5</sub> | `K_M4P5_AUGER` | 
| K | M<sub>4</sub> & Q<sub>1</sub> | `K_M4Q1_AUGER` | 
| K | M<sub>4</sub> & Q<sub>2</sub> | `K_M4Q2_AUGER` | 
| K | M<sub>4</sub> & Q<sub>3</sub> | `K_M4Q3_AUGER` | 
| K | M<sub>5</sub> & M<sub>5</sub> | `K_M5M5_AUGER` | 
| K | M<sub>5</sub> & N<sub>1</sub> | `K_M5N1_AUGER` | 
| K | M<sub>5</sub> & N<sub>2</sub> | `K_M5N2_AUGER` | 
| K | M<sub>5</sub> & N<sub>3</sub> | `K_M5N3_AUGER` | 
| K | M<sub>5</sub> & N<sub>4</sub> | `K_M5N4_AUGER` | 
| K | M<sub>5</sub> & N<sub>5</sub> | `K_M5N5_AUGER` | 
| K | M<sub>5</sub> & N<sub>6</sub> | `K_M5N6_AUGER` | 
| K | M<sub>5</sub> & N<sub>7</sub> | `K_M5N7_AUGER` | 
| K | M<sub>5</sub> & O<sub>1</sub> | `K_M5O1_AUGER` | 
| K | M<sub>5</sub> & O<sub>2</sub> | `K_M5O2_AUGER` | 
| K | M<sub>5</sub> & O<sub>3</sub> | `K_M5O3_AUGER` | 
| K | M<sub>5</sub> & O<sub>4</sub> | `K_M5O4_AUGER` | 
| K | M<sub>5</sub> & O<sub>5</sub> | `K_M5O5_AUGER` | 
| K | M<sub>5</sub> & O<sub>6</sub> | `K_M5O6_AUGER` | 
| K | M<sub>5</sub> & O<sub>7</sub> | `K_M5O7_AUGER` | 
| K | M<sub>5</sub> & P<sub>1</sub> | `K_M5P1_AUGER` | 
| K | M<sub>5</sub> & P<sub>2</sub> | `K_M5P2_AUGER` | 
| K | M<sub>5</sub> & P<sub>3</sub> | `K_M5P3_AUGER` | 
| K | M<sub>5</sub> & P<sub>4</sub> | `K_M5P4_AUGER` | 
| K | M<sub>5</sub> & P<sub>5</sub> | `K_M5P5_AUGER` | 
| K | M<sub>5</sub> & Q<sub>1</sub> | `K_M5Q1_AUGER` | 
| K | M<sub>5</sub> & Q<sub>2</sub> | `K_M5Q2_AUGER` | 
| K | M<sub>5</sub> & Q<sub>3</sub> | `K_M5Q3_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & L<sub>2</sub> | `L1_L2L2_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & L<sub>3</sub> | `L1_L2L3_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & M<sub>1</sub> | `L1_L2M1_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & M<sub>2</sub> | `L1_L2M2_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & M<sub>3</sub> | `L1_L2M3_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & M<sub>4</sub> | `L1_L2M4_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & M<sub>5</sub> | `L1_L2M5_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & N<sub>1</sub> | `L1_L2N1_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & N<sub>2</sub> | `L1_L2N2_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & N<sub>3</sub> | `L1_L2N3_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & N<sub>4</sub> | `L1_L2N4_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & N<sub>5</sub> | `L1_L2N5_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & N<sub>6</sub> | `L1_L2N6_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & N<sub>7</sub> | `L1_L2N7_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & O<sub>1</sub> | `L1_L2O1_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & O<sub>2</sub> | `L1_L2O2_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & O<sub>3</sub> | `L1_L2O3_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & O<sub>4</sub> | `L1_L2O4_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & O<sub>5</sub> | `L1_L2O5_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & O<sub>6</sub> | `L1_L2O6_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & O<sub>7</sub> | `L1_L2O7_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & P<sub>1</sub> | `L1_L2P1_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & P<sub>2</sub> | `L1_L2P2_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & P<sub>3</sub> | `L1_L2P3_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & P<sub>4</sub> | `L1_L2P4_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & P<sub>5</sub> | `L1_L2P5_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & Q<sub>1</sub> | `L1_L2Q1_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & Q<sub>2</sub> | `L1_L2Q2_AUGER` | 
| L<sub>1</sub> | L<sub>2</sub> & Q<sub>3</sub> | `L1_L2Q3_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & L<sub>2</sub> | `L1_L3L2_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & L<sub>3</sub> | `L1_L3L3_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & M<sub>1</sub> | `L1_L3M1_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & M<sub>2</sub> | `L1_L3M2_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & M<sub>3</sub> | `L1_L3M3_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & M<sub>4</sub> | `L1_L3M4_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & M<sub>5</sub> | `L1_L3M5_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & N<sub>1</sub> | `L1_L3N1_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & N<sub>2</sub> | `L1_L3N2_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & N<sub>3</sub> | `L1_L3N3_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & N<sub>4</sub> | `L1_L3N4_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & N<sub>5</sub> | `L1_L3N5_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & N<sub>6</sub> | `L1_L3N6_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & N<sub>7</sub> | `L1_L3N7_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & O<sub>1</sub> | `L1_L3O1_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & O<sub>2</sub> | `L1_L3O2_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & O<sub>3</sub> | `L1_L3O3_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & O<sub>4</sub> | `L1_L3O4_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & O<sub>5</sub> | `L1_L3O5_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & O<sub>6</sub> | `L1_L3O6_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & O<sub>7</sub> | `L1_L3O7_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & P<sub>1</sub> | `L1_L3P1_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & P<sub>2</sub> | `L1_L3P2_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & P<sub>3</sub> | `L1_L3P3_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & P<sub>4</sub> | `L1_L3P4_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & P<sub>5</sub> | `L1_L3P5_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & Q<sub>1</sub> | `L1_L3Q1_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & Q<sub>2</sub> | `L1_L3Q2_AUGER` | 
| L<sub>1</sub> | L<sub>3</sub> & Q<sub>3</sub> | `L1_L3Q3_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & L<sub>2</sub> | `L1_M1L2_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & L<sub>3</sub> | `L1_M1L3_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & M<sub>1</sub> | `L1_M1M1_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & M<sub>2</sub> | `L1_M1M2_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & M<sub>3</sub> | `L1_M1M3_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & M<sub>4</sub> | `L1_M1M4_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & M<sub>5</sub> | `L1_M1M5_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & N<sub>1</sub> | `L1_M1N1_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & N<sub>2</sub> | `L1_M1N2_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & N<sub>3</sub> | `L1_M1N3_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & N<sub>4</sub> | `L1_M1N4_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & N<sub>5</sub> | `L1_M1N5_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & N<sub>6</sub> | `L1_M1N6_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & N<sub>7</sub> | `L1_M1N7_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & O<sub>1</sub> | `L1_M1O1_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & O<sub>2</sub> | `L1_M1O2_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & O<sub>3</sub> | `L1_M1O3_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & O<sub>4</sub> | `L1_M1O4_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & O<sub>5</sub> | `L1_M1O5_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & O<sub>6</sub> | `L1_M1O6_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & O<sub>7</sub> | `L1_M1O7_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & P<sub>1</sub> | `L1_M1P1_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & P<sub>2</sub> | `L1_M1P2_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & P<sub>3</sub> | `L1_M1P3_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & P<sub>4</sub> | `L1_M1P4_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & P<sub>5</sub> | `L1_M1P5_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & Q<sub>1</sub> | `L1_M1Q1_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & Q<sub>2</sub> | `L1_M1Q2_AUGER` | 
| L<sub>1</sub> | M<sub>1</sub> & Q<sub>3</sub> | `L1_M1Q3_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & L<sub>2</sub> | `L1_M2L2_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & L<sub>3</sub> | `L1_M2L3_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & M<sub>1</sub> | `L1_M2M1_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & M<sub>2</sub> | `L1_M2M2_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & M<sub>3</sub> | `L1_M2M3_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & M<sub>4</sub> | `L1_M2M4_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & M<sub>5</sub> | `L1_M2M5_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & N<sub>1</sub> | `L1_M2N1_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & N<sub>2</sub> | `L1_M2N2_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & N<sub>3</sub> | `L1_M2N3_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & N<sub>4</sub> | `L1_M2N4_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & N<sub>5</sub> | `L1_M2N5_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & N<sub>6</sub> | `L1_M2N6_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & N<sub>7</sub> | `L1_M2N7_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & O<sub>1</sub> | `L1_M2O1_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & O<sub>2</sub> | `L1_M2O2_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & O<sub>3</sub> | `L1_M2O3_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & O<sub>4</sub> | `L1_M2O4_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & O<sub>5</sub> | `L1_M2O5_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & O<sub>6</sub> | `L1_M2O6_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & O<sub>7</sub> | `L1_M2O7_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & P<sub>1</sub> | `L1_M2P1_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & P<sub>2</sub> | `L1_M2P2_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & P<sub>3</sub> | `L1_M2P3_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & P<sub>4</sub> | `L1_M2P4_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & P<sub>5</sub> | `L1_M2P5_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & Q<sub>1</sub> | `L1_M2Q1_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & Q<sub>2</sub> | `L1_M2Q2_AUGER` | 
| L<sub>1</sub> | M<sub>2</sub> & Q<sub>3</sub> | `L1_M2Q3_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & L<sub>2</sub> | `L1_M3L2_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & L<sub>3</sub> | `L1_M3L3_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & M<sub>1</sub> | `L1_M3M1_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & M<sub>2</sub> | `L1_M3M2_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & M<sub>3</sub> | `L1_M3M3_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & M<sub>4</sub> | `L1_M3M4_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & M<sub>5</sub> | `L1_M3M5_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & N<sub>1</sub> | `L1_M3N1_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & N<sub>2</sub> | `L1_M3N2_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & N<sub>3</sub> | `L1_M3N3_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & N<sub>4</sub> | `L1_M3N4_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & N<sub>5</sub> | `L1_M3N5_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & N<sub>6</sub> | `L1_M3N6_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & N<sub>7</sub> | `L1_M3N7_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & O<sub>1</sub> | `L1_M3O1_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & O<sub>2</sub> | `L1_M3O2_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & O<sub>3</sub> | `L1_M3O3_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & O<sub>4</sub> | `L1_M3O4_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & O<sub>5</sub> | `L1_M3O5_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & O<sub>6</sub> | `L1_M3O6_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & O<sub>7</sub> | `L1_M3O7_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & P<sub>1</sub> | `L1_M3P1_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & P<sub>2</sub> | `L1_M3P2_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & P<sub>3</sub> | `L1_M3P3_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & P<sub>4</sub> | `L1_M3P4_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & P<sub>5</sub> | `L1_M3P5_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & Q<sub>1</sub> | `L1_M3Q1_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & Q<sub>2</sub> | `L1_M3Q2_AUGER` | 
| L<sub>1</sub> | M<sub>3</sub> & Q<sub>3</sub> | `L1_M3Q3_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & L<sub>2</sub> | `L1_M4L2_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & L<sub>3</sub> | `L1_M4L3_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & M<sub>1</sub> | `L1_M4M1_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & M<sub>2</sub> | `L1_M4M2_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & M<sub>3</sub> | `L1_M4M3_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & M<sub>4</sub> | `L1_M4M4_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & M<sub>5</sub> | `L1_M4M5_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & N<sub>1</sub> | `L1_M4N1_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & N<sub>2</sub> | `L1_M4N2_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & N<sub>3</sub> | `L1_M4N3_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & N<sub>4</sub> | `L1_M4N4_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & N<sub>5</sub> | `L1_M4N5_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & N<sub>6</sub> | `L1_M4N6_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & N<sub>7</sub> | `L1_M4N7_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & O<sub>1</sub> | `L1_M4O1_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & O<sub>2</sub> | `L1_M4O2_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & O<sub>3</sub> | `L1_M4O3_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & O<sub>4</sub> | `L1_M4O4_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & O<sub>5</sub> | `L1_M4O5_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & O<sub>6</sub> | `L1_M4O6_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & O<sub>7</sub> | `L1_M4O7_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & P<sub>1</sub> | `L1_M4P1_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & P<sub>2</sub> | `L1_M4P2_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & P<sub>3</sub> | `L1_M4P3_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & P<sub>4</sub> | `L1_M4P4_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & P<sub>5</sub> | `L1_M4P5_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & Q<sub>1</sub> | `L1_M4Q1_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & Q<sub>2</sub> | `L1_M4Q2_AUGER` | 
| L<sub>1</sub> | M<sub>4</sub> & Q<sub>3</sub> | `L1_M4Q3_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & L<sub>2</sub> | `L1_M5L2_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & L<sub>3</sub> | `L1_M5L3_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & M<sub>1</sub> | `L1_M5M1_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & M<sub>2</sub> | `L1_M5M2_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & M<sub>3</sub> | `L1_M5M3_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & M<sub>4</sub> | `L1_M5M4_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & M<sub>5</sub> | `L1_M5M5_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & N<sub>1</sub> | `L1_M5N1_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & N<sub>2</sub> | `L1_M5N2_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & N<sub>3</sub> | `L1_M5N3_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & N<sub>4</sub> | `L1_M5N4_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & N<sub>5</sub> | `L1_M5N5_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & N<sub>6</sub> | `L1_M5N6_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & N<sub>7</sub> | `L1_M5N7_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & O<sub>1</sub> | `L1_M5O1_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & O<sub>2</sub> | `L1_M5O2_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & O<sub>3</sub> | `L1_M5O3_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & O<sub>4</sub> | `L1_M5O4_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & O<sub>5</sub> | `L1_M5O5_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & O<sub>6</sub> | `L1_M5O6_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & O<sub>7</sub> | `L1_M5O7_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & P<sub>1</sub> | `L1_M5P1_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & P<sub>2</sub> | `L1_M5P2_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & P<sub>3</sub> | `L1_M5P3_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & P<sub>4</sub> | `L1_M5P4_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & P<sub>5</sub> | `L1_M5P5_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & Q<sub>1</sub> | `L1_M5Q1_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & Q<sub>2</sub> | `L1_M5Q2_AUGER` | 
| L<sub>1</sub> | M<sub>5</sub> & Q<sub>3</sub> | `L1_M5Q3_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & L<sub>3</sub> | `L2_L3L3_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & M<sub>1</sub> | `L2_L3M1_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & M<sub>2</sub> | `L2_L3M2_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & M<sub>3</sub> | `L2_L3M3_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & M<sub>4</sub> | `L2_L3M4_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & M<sub>5</sub> | `L2_L3M5_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & N<sub>1</sub> | `L2_L3N1_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & N<sub>2</sub> | `L2_L3N2_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & N<sub>3</sub> | `L2_L3N3_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & N<sub>4</sub> | `L2_L3N4_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & N<sub>5</sub> | `L2_L3N5_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & N<sub>6</sub> | `L2_L3N6_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & N<sub>7</sub> | `L2_L3N7_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & O<sub>1</sub> | `L2_L3O1_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & O<sub>2</sub> | `L2_L3O2_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & O<sub>3</sub> | `L2_L3O3_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & O<sub>4</sub> | `L2_L3O4_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & O<sub>5</sub> | `L2_L3O5_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & O<sub>6</sub> | `L2_L3O6_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & O<sub>7</sub> | `L2_L3O7_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & P<sub>1</sub> | `L2_L3P1_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & P<sub>2</sub> | `L2_L3P2_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & P<sub>3</sub> | `L2_L3P3_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & P<sub>4</sub> | `L2_L3P4_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & P<sub>5</sub> | `L2_L3P5_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & Q<sub>1</sub> | `L2_L3Q1_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & Q<sub>2</sub> | `L2_L3Q2_AUGER` | 
| L<sub>2</sub> | L<sub>3</sub> & Q<sub>3</sub> | `L2_L3Q3_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & M<sub>1</sub> | `L2_M1M1_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & M<sub>2</sub> | `L2_M1M2_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & M<sub>3</sub> | `L2_M1M3_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & M<sub>4</sub> | `L2_M1M4_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & M<sub>5</sub> | `L2_M1M5_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & N<sub>1</sub> | `L2_M1N1_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & N<sub>2</sub> | `L2_M1N2_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & N<sub>3</sub> | `L2_M1N3_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & N<sub>4</sub> | `L2_M1N4_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & N<sub>5</sub> | `L2_M1N5_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & N<sub>6</sub> | `L2_M1N6_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & N<sub>7</sub> | `L2_M1N7_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & O<sub>1</sub> | `L2_M1O1_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & O<sub>2</sub> | `L2_M1O2_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & O<sub>3</sub> | `L2_M1O3_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & O<sub>4</sub> | `L2_M1O4_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & O<sub>5</sub> | `L2_M1O5_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & O<sub>6</sub> | `L2_M1O6_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & O<sub>7</sub> | `L2_M1O7_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & P<sub>1</sub> | `L2_M1P1_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & P<sub>2</sub> | `L2_M1P2_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & P<sub>3</sub> | `L2_M1P3_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & P<sub>4</sub> | `L2_M1P4_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & P<sub>5</sub> | `L2_M1P5_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & Q<sub>1</sub> | `L2_M1Q1_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & Q<sub>2</sub> | `L2_M1Q2_AUGER` | 
| L<sub>2</sub> | M<sub>1</sub> & Q<sub>3</sub> | `L2_M1Q3_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & L<sub>3</sub> | `L2_M2L3_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & M<sub>1</sub> | `L2_M2M1_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & M<sub>2</sub> | `L2_M2M2_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & M<sub>3</sub> | `L2_M2M3_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & M<sub>4</sub> | `L2_M2M4_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & M<sub>5</sub> | `L2_M2M5_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & N<sub>1</sub> | `L2_M2N1_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & N<sub>2</sub> | `L2_M2N2_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & N<sub>3</sub> | `L2_M2N3_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & N<sub>4</sub> | `L2_M2N4_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & N<sub>5</sub> | `L2_M2N5_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & N<sub>6</sub> | `L2_M2N6_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & N<sub>7</sub> | `L2_M2N7_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & O<sub>1</sub> | `L2_M2O1_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & O<sub>2</sub> | `L2_M2O2_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & O<sub>3</sub> | `L2_M2O3_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & O<sub>4</sub> | `L2_M2O4_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & O<sub>5</sub> | `L2_M2O5_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & O<sub>6</sub> | `L2_M2O6_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & O<sub>7</sub> | `L2_M2O7_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & P<sub>1</sub> | `L2_M2P1_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & P<sub>2</sub> | `L2_M2P2_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & P<sub>3</sub> | `L2_M2P3_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & P<sub>4</sub> | `L2_M2P4_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & P<sub>5</sub> | `L2_M2P5_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & Q<sub>1</sub> | `L2_M2Q1_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & Q<sub>2</sub> | `L2_M2Q2_AUGER` | 
| L<sub>2</sub> | M<sub>2</sub> & Q<sub>3</sub> | `L2_M2Q3_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & L<sub>3</sub> | `L2_M3L3_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & M<sub>1</sub> | `L2_M3M1_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & M<sub>2</sub> | `L2_M3M2_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & M<sub>3</sub> | `L2_M3M3_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & M<sub>4</sub> | `L2_M3M4_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & M<sub>5</sub> | `L2_M3M5_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & N<sub>1</sub> | `L2_M3N1_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & N<sub>2</sub> | `L2_M3N2_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & N<sub>3</sub> | `L2_M3N3_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & N<sub>4</sub> | `L2_M3N4_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & N<sub>5</sub> | `L2_M3N5_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & N<sub>6</sub> | `L2_M3N6_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & N<sub>7</sub> | `L2_M3N7_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & O<sub>1</sub> | `L2_M3O1_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & O<sub>2</sub> | `L2_M3O2_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & O<sub>3</sub> | `L2_M3O3_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & O<sub>4</sub> | `L2_M3O4_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & O<sub>5</sub> | `L2_M3O5_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & O<sub>6</sub> | `L2_M3O6_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & O<sub>7</sub> | `L2_M3O7_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & P<sub>1</sub> | `L2_M3P1_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & P<sub>2</sub> | `L2_M3P2_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & P<sub>3</sub> | `L2_M3P3_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & P<sub>4</sub> | `L2_M3P4_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & P<sub>5</sub> | `L2_M3P5_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & Q<sub>1</sub> | `L2_M3Q1_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & Q<sub>2</sub> | `L2_M3Q2_AUGER` | 
| L<sub>2</sub> | M<sub>3</sub> & Q<sub>3</sub> | `L2_M3Q3_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & L<sub>3</sub> | `L2_M4L3_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & M<sub>1</sub> | `L2_M4M1_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & M<sub>2</sub> | `L2_M4M2_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & M<sub>3</sub> | `L2_M4M3_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & M<sub>4</sub> | `L2_M4M4_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & M<sub>5</sub> | `L2_M4M5_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & N<sub>1</sub> | `L2_M4N1_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & N<sub>2</sub> | `L2_M4N2_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & N<sub>3</sub> | `L2_M4N3_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & N<sub>4</sub> | `L2_M4N4_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & N<sub>5</sub> | `L2_M4N5_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & N<sub>6</sub> | `L2_M4N6_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & N<sub>7</sub> | `L2_M4N7_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & O<sub>1</sub> | `L2_M4O1_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & O<sub>2</sub> | `L2_M4O2_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & O<sub>3</sub> | `L2_M4O3_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & O<sub>4</sub> | `L2_M4O4_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & O<sub>5</sub> | `L2_M4O5_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & O<sub>6</sub> | `L2_M4O6_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & O<sub>7</sub> | `L2_M4O7_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & P<sub>1</sub> | `L2_M4P1_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & P<sub>2</sub> | `L2_M4P2_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & P<sub>3</sub> | `L2_M4P3_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & P<sub>4</sub> | `L2_M4P4_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & P<sub>5</sub> | `L2_M4P5_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & Q<sub>1</sub> | `L2_M4Q1_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & Q<sub>2</sub> | `L2_M4Q2_AUGER` | 
| L<sub>2</sub> | M<sub>4</sub> & Q<sub>3</sub> | `L2_M4Q3_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & L<sub>3</sub> | `L2_M5L3_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & M<sub>1</sub> | `L2_M5M1_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & M<sub>2</sub> | `L2_M5M2_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & M<sub>3</sub> | `L2_M5M3_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & M<sub>4</sub> | `L2_M5M4_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & M<sub>5</sub> | `L2_M5M5_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & N<sub>1</sub> | `L2_M5N1_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & N<sub>2</sub> | `L2_M5N2_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & N<sub>3</sub> | `L2_M5N3_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & N<sub>4</sub> | `L2_M5N4_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & N<sub>5</sub> | `L2_M5N5_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & N<sub>6</sub> | `L2_M5N6_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & N<sub>7</sub> | `L2_M5N7_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & O<sub>1</sub> | `L2_M5O1_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & O<sub>2</sub> | `L2_M5O2_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & O<sub>3</sub> | `L2_M5O3_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & O<sub>4</sub> | `L2_M5O4_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & O<sub>5</sub> | `L2_M5O5_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & O<sub>6</sub> | `L2_M5O6_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & O<sub>7</sub> | `L2_M5O7_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & P<sub>1</sub> | `L2_M5P1_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & P<sub>2</sub> | `L2_M5P2_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & P<sub>3</sub> | `L2_M5P3_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & P<sub>4</sub> | `L2_M5P4_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & P<sub>5</sub> | `L2_M5P5_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & Q<sub>1</sub> | `L2_M5Q1_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & Q<sub>2</sub> | `L2_M5Q2_AUGER` | 
| L<sub>2</sub> | M<sub>5</sub> & Q<sub>3</sub> | `L2_M5Q3_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & M<sub>1</sub> | `L3_M1M1_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & M<sub>2</sub> | `L3_M1M2_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & M<sub>3</sub> | `L3_M1M3_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & M<sub>4</sub> | `L3_M1M4_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & M<sub>5</sub> | `L3_M1M5_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & N<sub>1</sub> | `L3_M1N1_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & N<sub>2</sub> | `L3_M1N2_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & N<sub>3</sub> | `L3_M1N3_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & N<sub>4</sub> | `L3_M1N4_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & N<sub>5</sub> | `L3_M1N5_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & N<sub>6</sub> | `L3_M1N6_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & N<sub>7</sub> | `L3_M1N7_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & O<sub>1</sub> | `L3_M1O1_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & O<sub>2</sub> | `L3_M1O2_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & O<sub>3</sub> | `L3_M1O3_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & O<sub>4</sub> | `L3_M1O4_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & O<sub>5</sub> | `L3_M1O5_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & O<sub>6</sub> | `L3_M1O6_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & O<sub>7</sub> | `L3_M1O7_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & P<sub>1</sub> | `L3_M1P1_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & P<sub>2</sub> | `L3_M1P2_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & P<sub>3</sub> | `L3_M1P3_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & P<sub>4</sub> | `L3_M1P4_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & P<sub>5</sub> | `L3_M1P5_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & Q<sub>1</sub> | `L3_M1Q1_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & Q<sub>2</sub> | `L3_M1Q2_AUGER` | 
| L<sub>3</sub> | M<sub>1</sub> & Q<sub>3</sub> | `L3_M1Q3_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & M<sub>1</sub> | `L3_M2M1_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & M<sub>2</sub> | `L3_M2M2_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & M<sub>3</sub> | `L3_M2M3_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & M<sub>4</sub> | `L3_M2M4_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & M<sub>5</sub> | `L3_M2M5_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & N<sub>1</sub> | `L3_M2N1_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & N<sub>2</sub> | `L3_M2N2_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & N<sub>3</sub> | `L3_M2N3_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & N<sub>4</sub> | `L3_M2N4_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & N<sub>5</sub> | `L3_M2N5_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & N<sub>6</sub> | `L3_M2N6_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & N<sub>7</sub> | `L3_M2N7_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & O<sub>1</sub> | `L3_M2O1_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & O<sub>2</sub> | `L3_M2O2_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & O<sub>3</sub> | `L3_M2O3_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & O<sub>4</sub> | `L3_M2O4_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & O<sub>5</sub> | `L3_M2O5_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & O<sub>6</sub> | `L3_M2O6_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & O<sub>7</sub> | `L3_M2O7_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & P<sub>1</sub> | `L3_M2P1_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & P<sub>2</sub> | `L3_M2P2_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & P<sub>3</sub> | `L3_M2P3_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & P<sub>4</sub> | `L3_M2P4_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & P<sub>5</sub> | `L3_M2P5_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & Q<sub>1</sub> | `L3_M2Q1_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & Q<sub>2</sub> | `L3_M2Q2_AUGER` | 
| L<sub>3</sub> | M<sub>2</sub> & Q<sub>3</sub> | `L3_M2Q3_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & M<sub>1</sub> | `L3_M3M1_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & M<sub>2</sub> | `L3_M3M2_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & M<sub>3</sub> | `L3_M3M3_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & M<sub>4</sub> | `L3_M3M4_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & M<sub>5</sub> | `L3_M3M5_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & N<sub>1</sub> | `L3_M3N1_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & N<sub>2</sub> | `L3_M3N2_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & N<sub>3</sub> | `L3_M3N3_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & N<sub>4</sub> | `L3_M3N4_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & N<sub>5</sub> | `L3_M3N5_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & N<sub>6</sub> | `L3_M3N6_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & N<sub>7</sub> | `L3_M3N7_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & O<sub>1</sub> | `L3_M3O1_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & O<sub>2</sub> | `L3_M3O2_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & O<sub>3</sub> | `L3_M3O3_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & O<sub>4</sub> | `L3_M3O4_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & O<sub>5</sub> | `L3_M3O5_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & O<sub>6</sub> | `L3_M3O6_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & O<sub>7</sub> | `L3_M3O7_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & P<sub>1</sub> | `L3_M3P1_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & P<sub>2</sub> | `L3_M3P2_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & P<sub>3</sub> | `L3_M3P3_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & P<sub>4</sub> | `L3_M3P4_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & P<sub>5</sub> | `L3_M3P5_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & Q<sub>1</sub> | `L3_M3Q1_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & Q<sub>2</sub> | `L3_M3Q2_AUGER` | 
| L<sub>3</sub> | M<sub>3</sub> & Q<sub>3</sub> | `L3_M3Q3_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & M<sub>1</sub> | `L3_M4M1_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & M<sub>2</sub> | `L3_M4M2_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & M<sub>3</sub> | `L3_M4M3_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & M<sub>4</sub> | `L3_M4M4_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & M<sub>5</sub> | `L3_M4M5_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & N<sub>1</sub> | `L3_M4N1_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & N<sub>2</sub> | `L3_M4N2_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & N<sub>3</sub> | `L3_M4N3_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & N<sub>4</sub> | `L3_M4N4_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & N<sub>5</sub> | `L3_M4N5_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & N<sub>6</sub> | `L3_M4N6_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & N<sub>7</sub> | `L3_M4N7_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & O<sub>1</sub> | `L3_M4O1_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & O<sub>2</sub> | `L3_M4O2_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & O<sub>3</sub> | `L3_M4O3_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & O<sub>4</sub> | `L3_M4O4_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & O<sub>5</sub> | `L3_M4O5_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & O<sub>6</sub> | `L3_M4O6_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & O<sub>7</sub> | `L3_M4O7_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & P<sub>1</sub> | `L3_M4P1_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & P<sub>2</sub> | `L3_M4P2_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & P<sub>3</sub> | `L3_M4P3_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & P<sub>4</sub> | `L3_M4P4_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & P<sub>5</sub> | `L3_M4P5_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & Q<sub>1</sub> | `L3_M4Q1_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & Q<sub>2</sub> | `L3_M4Q2_AUGER` | 
| L<sub>3</sub> | M<sub>4</sub> & Q<sub>3</sub> | `L3_M4Q3_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & M<sub>1</sub> | `L3_M5M1_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & M<sub>2</sub> | `L3_M5M2_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & M<sub>3</sub> | `L3_M5M3_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & M<sub>4</sub> | `L3_M5M4_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & M<sub>5</sub> | `L3_M5M5_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & N<sub>1</sub> | `L3_M5N1_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & N<sub>2</sub> | `L3_M5N2_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & N<sub>3</sub> | `L3_M5N3_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & N<sub>4</sub> | `L3_M5N4_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & N<sub>5</sub> | `L3_M5N5_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & N<sub>6</sub> | `L3_M5N6_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & N<sub>7</sub> | `L3_M5N7_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & O<sub>1</sub> | `L3_M5O1_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & O<sub>2</sub> | `L3_M5O2_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & O<sub>3</sub> | `L3_M5O3_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & O<sub>4</sub> | `L3_M5O4_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & O<sub>5</sub> | `L3_M5O5_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & O<sub>6</sub> | `L3_M5O6_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & O<sub>7</sub> | `L3_M5O7_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & P<sub>1</sub> | `L3_M5P1_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & P<sub>2</sub> | `L3_M5P2_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & P<sub>3</sub> | `L3_M5P3_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & P<sub>4</sub> | `L3_M5P4_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & P<sub>5</sub> | `L3_M5P5_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & Q<sub>1</sub> | `L3_M5Q1_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & Q<sub>2</sub> | `L3_M5Q2_AUGER` | 
| L<sub>3</sub> | M<sub>5</sub> & Q<sub>3</sub> | `L3_M5Q3_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & M<sub>2</sub> | `M1_M2M2_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & M<sub>3</sub> | `M1_M2M3_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & M<sub>4</sub> | `M1_M2M4_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & M<sub>5</sub> | `M1_M2M5_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & N<sub>1</sub> | `M1_M2N1_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & N<sub>2</sub> | `M1_M2N2_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & N<sub>3</sub> | `M1_M2N3_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & N<sub>4</sub> | `M1_M2N4_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & N<sub>5</sub> | `M1_M2N5_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & N<sub>6</sub> | `M1_M2N6_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & N<sub>7</sub> | `M1_M2N7_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & O<sub>1</sub> | `M1_M2O1_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & O<sub>2</sub> | `M1_M2O2_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & O<sub>3</sub> | `M1_M2O3_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & O<sub>4</sub> | `M1_M2O4_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & O<sub>5</sub> | `M1_M2O5_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & O<sub>6</sub> | `M1_M2O6_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & O<sub>7</sub> | `M1_M2O7_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & P<sub>1</sub> | `M1_M2P1_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & P<sub>2</sub> | `M1_M2P2_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & P<sub>3</sub> | `M1_M2P3_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & P<sub>4</sub> | `M1_M2P4_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & P<sub>5</sub> | `M1_M2P5_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & Q<sub>1</sub> | `M1_M2Q1_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & Q<sub>2</sub> | `M1_M2Q2_AUGER` | 
| M<sub>1</sub> | M<sub>2</sub> & Q<sub>3</sub> | `M1_M2Q3_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & M<sub>2</sub> | `M1_M3M2_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & M<sub>3</sub> | `M1_M3M3_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & M<sub>4</sub> | `M1_M3M4_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & M<sub>5</sub> | `M1_M3M5_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & N<sub>1</sub> | `M1_M3N1_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & N<sub>2</sub> | `M1_M3N2_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & N<sub>3</sub> | `M1_M3N3_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & N<sub>4</sub> | `M1_M3N4_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & N<sub>5</sub> | `M1_M3N5_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & N<sub>6</sub> | `M1_M3N6_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & N<sub>7</sub> | `M1_M3N7_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & O<sub>1</sub> | `M1_M3O1_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & O<sub>2</sub> | `M1_M3O2_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & O<sub>3</sub> | `M1_M3O3_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & O<sub>4</sub> | `M1_M3O4_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & O<sub>5</sub> | `M1_M3O5_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & O<sub>6</sub> | `M1_M3O6_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & O<sub>7</sub> | `M1_M3O7_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & P<sub>1</sub> | `M1_M3P1_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & P<sub>2</sub> | `M1_M3P2_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & P<sub>3</sub> | `M1_M3P3_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & P<sub>4</sub> | `M1_M3P4_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & P<sub>5</sub> | `M1_M3P5_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & Q<sub>1</sub> | `M1_M3Q1_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & Q<sub>2</sub> | `M1_M3Q2_AUGER` | 
| M<sub>1</sub> | M<sub>3</sub> & Q<sub>3</sub> | `M1_M3Q3_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & M<sub>2</sub> | `M1_M4M2_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & M<sub>3</sub> | `M1_M4M3_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & M<sub>4</sub> | `M1_M4M4_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & M<sub>5</sub> | `M1_M4M5_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & N<sub>1</sub> | `M1_M4N1_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & N<sub>2</sub> | `M1_M4N2_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & N<sub>3</sub> | `M1_M4N3_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & N<sub>4</sub> | `M1_M4N4_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & N<sub>5</sub> | `M1_M4N5_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & N<sub>6</sub> | `M1_M4N6_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & N<sub>7</sub> | `M1_M4N7_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & O<sub>1</sub> | `M1_M4O1_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & O<sub>2</sub> | `M1_M4O2_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & O<sub>3</sub> | `M1_M4O3_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & O<sub>4</sub> | `M1_M4O4_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & O<sub>5</sub> | `M1_M4O5_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & O<sub>6</sub> | `M1_M4O6_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & O<sub>7</sub> | `M1_M4O7_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & P<sub>1</sub> | `M1_M4P1_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & P<sub>2</sub> | `M1_M4P2_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & P<sub>3</sub> | `M1_M4P3_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & P<sub>4</sub> | `M1_M4P4_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & P<sub>5</sub> | `M1_M4P5_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & Q<sub>1</sub> | `M1_M4Q1_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & Q<sub>2</sub> | `M1_M4Q2_AUGER` | 
| M<sub>1</sub> | M<sub>4</sub> & Q<sub>3</sub> | `M1_M4Q3_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & M<sub>2</sub> | `M1_M5M2_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & M<sub>3</sub> | `M1_M5M3_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & M<sub>4</sub> | `M1_M5M4_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & M<sub>5</sub> | `M1_M5M5_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & N<sub>1</sub> | `M1_M5N1_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & N<sub>2</sub> | `M1_M5N2_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & N<sub>3</sub> | `M1_M5N3_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & N<sub>4</sub> | `M1_M5N4_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & N<sub>5</sub> | `M1_M5N5_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & N<sub>6</sub> | `M1_M5N6_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & N<sub>7</sub> | `M1_M5N7_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & O<sub>1</sub> | `M1_M5O1_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & O<sub>2</sub> | `M1_M5O2_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & O<sub>3</sub> | `M1_M5O3_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & O<sub>4</sub> | `M1_M5O4_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & O<sub>5</sub> | `M1_M5O5_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & O<sub>6</sub> | `M1_M5O6_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & O<sub>7</sub> | `M1_M5O7_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & P<sub>1</sub> | `M1_M5P1_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & P<sub>2</sub> | `M1_M5P2_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & P<sub>3</sub> | `M1_M5P3_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & P<sub>4</sub> | `M1_M5P4_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & P<sub>5</sub> | `M1_M5P5_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & Q<sub>1</sub> | `M1_M5Q1_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & Q<sub>2</sub> | `M1_M5Q2_AUGER` | 
| M<sub>1</sub> | M<sub>5</sub> & Q<sub>3</sub> | `M1_M5Q3_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & M<sub>3</sub> | `M2_M3M3_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & M<sub>4</sub> | `M2_M3M4_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & M<sub>5</sub> | `M2_M3M5_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & N<sub>1</sub> | `M2_M3N1_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & N<sub>2</sub> | `M2_M3N2_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & N<sub>3</sub> | `M2_M3N3_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & N<sub>4</sub> | `M2_M3N4_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & N<sub>5</sub> | `M2_M3N5_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & N<sub>6</sub> | `M2_M3N6_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & N<sub>7</sub> | `M2_M3N7_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & O<sub>1</sub> | `M2_M3O1_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & O<sub>2</sub> | `M2_M3O2_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & O<sub>3</sub> | `M2_M3O3_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & O<sub>4</sub> | `M2_M3O4_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & O<sub>5</sub> | `M2_M3O5_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & O<sub>6</sub> | `M2_M3O6_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & O<sub>7</sub> | `M2_M3O7_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & P<sub>1</sub> | `M2_M3P1_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & P<sub>2</sub> | `M2_M3P2_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & P<sub>3</sub> | `M2_M3P3_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & P<sub>4</sub> | `M2_M3P4_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & P<sub>5</sub> | `M2_M3P5_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & Q<sub>1</sub> | `M2_M3Q1_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & Q<sub>2</sub> | `M2_M3Q2_AUGER` | 
| M<sub>2</sub> | M<sub>3</sub> & Q<sub>3</sub> | `M2_M3Q3_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & M<sub>3</sub> | `M2_M4M3_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & M<sub>4</sub> | `M2_M4M4_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & M<sub>5</sub> | `M2_M4M5_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & N<sub>1</sub> | `M2_M4N1_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & N<sub>2</sub> | `M2_M4N2_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & N<sub>3</sub> | `M2_M4N3_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & N<sub>4</sub> | `M2_M4N4_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & N<sub>5</sub> | `M2_M4N5_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & N<sub>6</sub> | `M2_M4N6_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & N<sub>7</sub> | `M2_M4N7_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & O<sub>1</sub> | `M2_M4O1_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & O<sub>2</sub> | `M2_M4O2_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & O<sub>3</sub> | `M2_M4O3_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & O<sub>4</sub> | `M2_M4O4_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & O<sub>5</sub> | `M2_M4O5_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & O<sub>6</sub> | `M2_M4O6_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & O<sub>7</sub> | `M2_M4O7_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & P<sub>1</sub> | `M2_M4P1_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & P<sub>2</sub> | `M2_M4P2_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & P<sub>3</sub> | `M2_M4P3_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & P<sub>4</sub> | `M2_M4P4_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & P<sub>5</sub> | `M2_M4P5_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & Q<sub>1</sub> | `M2_M4Q1_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & Q<sub>2</sub> | `M2_M4Q2_AUGER` | 
| M<sub>2</sub> | M<sub>4</sub> & Q<sub>3</sub> | `M2_M4Q3_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & M<sub>3</sub> | `M2_M5M3_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & M<sub>4</sub> | `M2_M5M4_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & M<sub>5</sub> | `M2_M5M5_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & N<sub>1</sub> | `M2_M5N1_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & N<sub>2</sub> | `M2_M5N2_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & N<sub>3</sub> | `M2_M5N3_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & N<sub>4</sub> | `M2_M5N4_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & N<sub>5</sub> | `M2_M5N5_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & N<sub>6</sub> | `M2_M5N6_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & N<sub>7</sub> | `M2_M5N7_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & O<sub>1</sub> | `M2_M5O1_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & O<sub>2</sub> | `M2_M5O2_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & O<sub>3</sub> | `M2_M5O3_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & O<sub>4</sub> | `M2_M5O4_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & O<sub>5</sub> | `M2_M5O5_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & O<sub>6</sub> | `M2_M5O6_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & O<sub>7</sub> | `M2_M5O7_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & P<sub>1</sub> | `M2_M5P1_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & P<sub>2</sub> | `M2_M5P2_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & P<sub>3</sub> | `M2_M5P3_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & P<sub>4</sub> | `M2_M5P4_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & P<sub>5</sub> | `M2_M5P5_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & Q<sub>1</sub> | `M2_M5Q1_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & Q<sub>2</sub> | `M2_M5Q2_AUGER` | 
| M<sub>2</sub> | M<sub>5</sub> & Q<sub>3</sub> | `M2_M5Q3_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & M<sub>4</sub> | `M3_M4M4_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & M<sub>5</sub> | `M3_M4M5_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & N<sub>1</sub> | `M3_M4N1_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & N<sub>2</sub> | `M3_M4N2_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & N<sub>3</sub> | `M3_M4N3_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & N<sub>4</sub> | `M3_M4N4_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & N<sub>5</sub> | `M3_M4N5_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & N<sub>6</sub> | `M3_M4N6_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & N<sub>7</sub> | `M3_M4N7_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & O<sub>1</sub> | `M3_M4O1_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & O<sub>2</sub> | `M3_M4O2_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & O<sub>3</sub> | `M3_M4O3_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & O<sub>4</sub> | `M3_M4O4_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & O<sub>5</sub> | `M3_M4O5_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & O<sub>6</sub> | `M3_M4O6_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & O<sub>7</sub> | `M3_M4O7_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & P<sub>1</sub> | `M3_M4P1_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & P<sub>2</sub> | `M3_M4P2_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & P<sub>3</sub> | `M3_M4P3_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & P<sub>4</sub> | `M3_M4P4_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & P<sub>5</sub> | `M3_M4P5_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & Q<sub>1</sub> | `M3_M4Q1_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & Q<sub>2</sub> | `M3_M4Q2_AUGER` | 
| M<sub>3</sub> | M<sub>4</sub> & Q<sub>3</sub> | `M3_M4Q3_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & M<sub>4</sub> | `M3_M5M4_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & M<sub>5</sub> | `M3_M5M5_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & N<sub>1</sub> | `M3_M5N1_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & N<sub>2</sub> | `M3_M5N2_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & N<sub>3</sub> | `M3_M5N3_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & N<sub>4</sub> | `M3_M5N4_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & N<sub>5</sub> | `M3_M5N5_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & N<sub>6</sub> | `M3_M5N6_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & N<sub>7</sub> | `M3_M5N7_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & O<sub>1</sub> | `M3_M5O1_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & O<sub>2</sub> | `M3_M5O2_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & O<sub>3</sub> | `M3_M5O3_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & O<sub>4</sub> | `M3_M5O4_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & O<sub>5</sub> | `M3_M5O5_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & O<sub>6</sub> | `M3_M5O6_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & O<sub>7</sub> | `M3_M5O7_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & P<sub>1</sub> | `M3_M5P1_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & P<sub>2</sub> | `M3_M5P2_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & P<sub>3</sub> | `M3_M5P3_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & P<sub>4</sub> | `M3_M5P4_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & P<sub>5</sub> | `M3_M5P5_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & Q<sub>1</sub> | `M3_M5Q1_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & Q<sub>2</sub> | `M3_M5Q2_AUGER` | 
| M<sub>3</sub> | M<sub>5</sub> & Q<sub>3</sub> | `M3_M5Q3_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & M<sub>5</sub> | `M4_M5M5_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & N<sub>1</sub> | `M4_M5N1_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & N<sub>2</sub> | `M4_M5N2_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & N<sub>3</sub> | `M4_M5N3_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & N<sub>4</sub> | `M4_M5N4_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & N<sub>5</sub> | `M4_M5N5_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & N<sub>6</sub> | `M4_M5N6_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & N<sub>7</sub> | `M4_M5N7_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & O<sub>1</sub> | `M4_M5O1_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & O<sub>2</sub> | `M4_M5O2_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & O<sub>3</sub> | `M4_M5O3_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & O<sub>4</sub> | `M4_M5O4_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & O<sub>5</sub> | `M4_M5O5_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & O<sub>6</sub> | `M4_M5O6_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & O<sub>7</sub> | `M4_M5O7_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & P<sub>1</sub> | `M4_M5P1_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & P<sub>2</sub> | `M4_M5P2_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & P<sub>3</sub> | `M4_M5P3_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & P<sub>4</sub> | `M4_M5P4_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & P<sub>5</sub> | `M4_M5P5_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & Q<sub>1</sub> | `M4_M5Q1_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & Q<sub>2</sub> | `M4_M5Q2_AUGER` | 
| M<sub>4</sub> | M<sub>5</sub> & Q<sub>3</sub> | `M4_M5Q3_AUGER` | 

## NIST compound catalog macros

The functions `GetCompoundDataNISTByIndex` and `GetCompoundDataNISTByName` provide access to the compositions of a large number of commonly used compounds, obtained from the NIST website.
The following table has two columns: the first for the macros that are intended to be used as argument to `GetCompoundDataNISTByIndex`, while the second contains the names that should be provided to the `GetCompoundDataNISTByName` function, as well as the cross section functions with the `_CP` suffix. The list of names in the second column is identical to the array of strings that can be queried using `GetCompoundDataNISTList`. 

| NIST compound catalog macro | NIST compound catalog name |
|:-----------------------------|:----------------------------|
| `NIST_COMPOUND_A_150_TISSUE_EQUIVALENT_PLASTIC` | A-150 Tissue-Equivalent Plastic |
| `NIST_COMPOUND_ACETONE` | Acetone |
| `NIST_COMPOUND_ACETYLENE` | Acetylene |
| `NIST_COMPOUND_ADENINE` | Adenine |
| `NIST_COMPOUND_ADIPOSE_TISSUE_ICRP` | Adipose Tissue (ICRP) |
| `NIST_COMPOUND_AIR_DRY_NEAR_SEA_LEVEL` | Air, Dry (near sea level) |
| `NIST_COMPOUND_ALANINE` | Alanine |
| `NIST_COMPOUND_ALUMINUM_OXIDE` | Aluminum Oxide |
| `NIST_COMPOUND_AMBER` | Amber |
| `NIST_COMPOUND_AMMONIA` | Ammonia |
| `NIST_COMPOUND_ANILINE` | Aniline |
| `NIST_COMPOUND_ANTHRACENE` | Anthracene |
| `NIST_COMPOUND_B_100_BONE_EQUIVALENT_PLASTIC` | B-100 Bone-Equivalent Plastic |
| `NIST_COMPOUND_BAKELITE` | Bakelite |
| `NIST_COMPOUND_BARIUM_FLUORIDE` | Barium Fluoride |
| `NIST_COMPOUND_BARIUM_SULFATE` | Barium Sulfate |
| `NIST_COMPOUND_BENZENE` | Benzene |
| `NIST_COMPOUND_BERYLLIUM_OXIDE` | Beryllium oxide |
| `NIST_COMPOUND_BISMUTH_GERMANIUM_OXIDE` | Bismuth Germanium oxide |
| `NIST_COMPOUND_BLOOD_ICRP` | Blood (ICRP) |
| `NIST_COMPOUND_BONE_COMPACT_ICRU` | Bone, Compact (ICRU) |
| `NIST_COMPOUND_BONE_CORTICAL_ICRP` | Bone, Cortical (ICRP) |
| `NIST_COMPOUND_BORON_CARBIDE` | Boron Carbide |
| `NIST_COMPOUND_BORON_OXIDE` | Boron Oxide |
| `NIST_COMPOUND_BRAIN_ICRP` | Brain (ICRP) |
| `NIST_COMPOUND_BUTANE` | Butane |
| `NIST_COMPOUND_N_BUTYL_ALCOHOL` | N-Butyl Alcohol |
| `NIST_COMPOUND_C_552_AIR_EQUIVALENT_PLASTIC` | C-552 Air-Equivalent Plastic |
| `NIST_COMPOUND_CADMIUM_TELLURIDE` | Cadmium Telluride |
| `NIST_COMPOUND_CADMIUM_TUNGSTATE` | Cadmium Tungstate |
| `NIST_COMPOUND_CALCIUM_CARBONATE` | Calcium Carbonate |
| `NIST_COMPOUND_CALCIUM_FLUORIDE` | Calcium Fluoride |
| `NIST_COMPOUND_CALCIUM_OXIDE` | Calcium Oxide |
| `NIST_COMPOUND_CALCIUM_SULFATE` | Calcium Sulfate |
| `NIST_COMPOUND_CALCIUM_TUNGSTATE` | Calcium Tungstate |
| `NIST_COMPOUND_CARBON_DIOXIDE` | Carbon Dioxide |
| `NIST_COMPOUND_CARBON_TETRACHLORIDE` | Carbon Tetrachloride |
| `NIST_COMPOUND_CELLULOSE_ACETATE_CELLOPHANE` | Cellulose Acetate, Cellophane |
| `NIST_COMPOUND_CELLULOSE_ACETATE_BUTYRATE` | Cellulose Acetate Butyrate |
| `NIST_COMPOUND_CELLULOSE_NITRATE` | Cellulose Nitrate |
| `NIST_COMPOUND_CERIC_SULFATE_DOSIMETER_SOLUTION` | Ceric Sulfate Dosimeter Solution |
| `NIST_COMPOUND_CESIUM_FLUORIDE` | Cesium Fluoride |
| `NIST_COMPOUND_CESIUM_IODIDE` | Cesium Iodide |
| `NIST_COMPOUND_CHLOROBENZENE` | Chlorobenzene |
| `NIST_COMPOUND_CHLOROFORM` | Chloroform |
| `NIST_COMPOUND_CONCRETE_PORTLAND` | Concrete, Portland |
| `NIST_COMPOUND_CYCLOHEXANE` | Cyclohexane |
| `NIST_COMPOUND_12_DDIHLOROBENZENE` | 1,2-Ddihlorobenzene |
| `NIST_COMPOUND_DICHLORODIETHYL_ETHER` | Dichlorodiethyl Ether |
| `NIST_COMPOUND_12_DICHLOROETHANE` | 1,2-Dichloroethane |
| `NIST_COMPOUND_DIETHYL_ETHER` | Diethyl Ether |
| `NIST_COMPOUND_NN_DIMETHYL_FORMAMIDE` | N,N-Dimethyl Formamide |
| `NIST_COMPOUND_DIMETHYL_SULFOXIDE` | Dimethyl Sulfoxide |
| `NIST_COMPOUND_ETHANE` | Ethane |
| `NIST_COMPOUND_ETHYL_ALCOHOL` | Ethyl Alcohol |
| `NIST_COMPOUND_ETHYL_CELLULOSE` | Ethyl Cellulose |
| `NIST_COMPOUND_ETHYLENE` | Ethylene |
| `NIST_COMPOUND_EYE_LENS_ICRP` | Eye Lens (ICRP) |
| `NIST_COMPOUND_FERRIC_OXIDE` | Ferric Oxide |
| `NIST_COMPOUND_FERROBORIDE` | Ferroboride |
| `NIST_COMPOUND_FERROUS_OXIDE` | Ferrous Oxide |
| `NIST_COMPOUND_FERROUS_SULFATE_DOSIMETER_SOLUTION` | Ferrous Sulfate Dosimeter Solution |
| `NIST_COMPOUND_FREON_12` | Freon-12 |
| `NIST_COMPOUND_FREON_12B2` | Freon-12B2 |
| `NIST_COMPOUND_FREON_13` | Freon-13 |
| `NIST_COMPOUND_FREON_13B1` | Freon-13B1 |
| `NIST_COMPOUND_FREON_13I1` | Freon-13I1 |
| `NIST_COMPOUND_GADOLINIUM_OXYSULFIDE` | Gadolinium Oxysulfide |
| `NIST_COMPOUND_GALLIUM_ARSENIDE` | Gallium Arsenide |
| `NIST_COMPOUND_GEL_IN_PHOTOGRAPHIC_EMULSION` | Gel in Photographic Emulsion |
| `NIST_COMPOUND_GLASS_PYREX` | Glass, Pyrex |
| `NIST_COMPOUND_GLASS_LEAD` | Glass, Lead |
| `NIST_COMPOUND_GLASS_PLATE` | Glass, Plate |
| `NIST_COMPOUND_GLUCOSE` | Glucose |
| `NIST_COMPOUND_GLUTAMINE` | Glutamine |
| `NIST_COMPOUND_GLYCEROL` | Glycerol |
| `NIST_COMPOUND_GUANINE` | Guanine |
| `NIST_COMPOUND_GYPSUM_PLASTER_OF_PARIS` | Gypsum, Plaster of Paris |
| `NIST_COMPOUND_N_HEPTANE` | N-Heptane |
| `NIST_COMPOUND_N_HEXANE` | N-Hexane |
| `NIST_COMPOUND_KAPTON_POLYIMIDE_FILM` | Kapton Polyimide Film |
| `NIST_COMPOUND_LANTHANUM_OXYBROMIDE` | Lanthanum Oxybromide |
| `NIST_COMPOUND_LANTHANUM_OXYSULFIDE` | Lanthanum Oxysulfide |
| `NIST_COMPOUND_LEAD_OXIDE` | Lead Oxide |
| `NIST_COMPOUND_LITHIUM_AMIDE` | Lithium Amide |
| `NIST_COMPOUND_LITHIUM_CARBONATE` | Lithium Carbonate |
| `NIST_COMPOUND_LITHIUM_FLUORIDE` | Lithium Fluoride |
| `NIST_COMPOUND_LITHIUM_HYDRIDE` | Lithium Hydride |
| `NIST_COMPOUND_LITHIUM_IODIDE` | Lithium Iodide |
| `NIST_COMPOUND_LITHIUM_OXIDE` | Lithium Oxide |
| `NIST_COMPOUND_LITHIUM_TETRABORATE` | Lithium Tetraborate |
| `NIST_COMPOUND_LUNG_ICRP` | Lung (ICRP) |
| `NIST_COMPOUND_M3_WAX` | M3 Wax |
| `NIST_COMPOUND_MAGNESIUM_CARBONATE` | Magnesium Carbonate |
| `NIST_COMPOUND_MAGNESIUM_FLUORIDE` | Magnesium Fluoride |
| `NIST_COMPOUND_MAGNESIUM_OXIDE` | Magnesium Oxide |
| `NIST_COMPOUND_MAGNESIUM_TETRABORATE` | Magnesium Tetraborate |
| `NIST_COMPOUND_MERCURIC_IODIDE` | Mercuric Iodide |
| `NIST_COMPOUND_METHANE` | Methane |
| `NIST_COMPOUND_METHANOL` | Methanol |
| `NIST_COMPOUND_MIX_D_WAX` | Mix D Wax |
| `NIST_COMPOUND_MS20_TISSUE_SUBSTITUTE` | MS20 Tissue Substitute |
| `NIST_COMPOUND_MUSCLE_SKELETAL` | Muscle, Skeletal |
| `NIST_COMPOUND_MUSCLE_STRIATED` | Muscle, Striated |
| `NIST_COMPOUND_MUSCLE_EQUIVALENT_LIQUID_WITH_SUCROSE` | Muscle-Equivalent Liquid, with Sucrose |
| `NIST_COMPOUND_MUSCLE_EQUIVALENT_LIQUID_WITHOUT_SUCROSE` | Muscle-Equivalent Liquid, without Sucrose |
| `NIST_COMPOUND_NAPHTHALENE` | Naphthalene |
| `NIST_COMPOUND_NITROBENZENE` | Nitrobenzene |
| `NIST_COMPOUND_NITROUS_OXIDE` | Nitrous Oxide |
| `NIST_COMPOUND_NYLON_DU_PONT_ELVAMIDE_8062` | Nylon, Du Pont ELVAmide 8062 |
| `NIST_COMPOUND_NYLON_TYPE_6_AND_TYPE_66` | Nylon, type 6 and type 6/6 |
| `NIST_COMPOUND_NYLON_TYPE_610` | Nylon, type 6/10 |
| `NIST_COMPOUND_NYLON_TYPE_11_RILSAN` | Nylon, type 11 (Rilsan) |
| `NIST_COMPOUND_OCTANE_LIQUID` | Octane, Liquid |
| `NIST_COMPOUND_PARAFFIN_WAX` | Paraffin Wax |
| `NIST_COMPOUND_N_PENTANE` | N-Pentane |
| `NIST_COMPOUND_PHOTOGRAPHIC_EMULSION` | Photographic Emulsion |
| `NIST_COMPOUND_PLASTIC_SCINTILLATOR_VINYLTOLUENE_BASED` | Plastic Scintillator (Vinyltoluene based) |
| `NIST_COMPOUND_PLUTONIUM_DIOXIDE` | Plutonium Dioxide |
| `NIST_COMPOUND_POLYACRYLONITRILE` | Polyacrylonitrile |
| `NIST_COMPOUND_POLYCARBONATE_MAKROLON_LEXAN` | Polycarbonate (Makrolon, Lexan) |
| `NIST_COMPOUND_POLYCHLOROSTYRENE` | Polychlorostyrene |
| `NIST_COMPOUND_POLYETHYLENE` | Polyethylene |
| `NIST_COMPOUND_POLYETHYLENE_TEREPHTHALATE_MYLAR` | Polyethylene Terephthalate (Mylar) |
| `NIST_COMPOUND_POLYMETHYL_METHACRALATE_LUCITE_PERSPEX` | Polymethyl Methacralate (Lucite, Perspex) |
| `NIST_COMPOUND_POLYOXYMETHYLENE` | Polyoxymethylene |
| `NIST_COMPOUND_POLYPROPYLENE` | Polypropylene |
| `NIST_COMPOUND_POLYSTYRENE` | Polystyrene |
| `NIST_COMPOUND_POLYTETRAFLUOROETHYLENE_TEFLON` | Polytetrafluoroethylene (Teflon) |
| `NIST_COMPOUND_POLYTRIFLUOROCHLOROETHYLENE` | Polytrifluorochloroethylene |
| `NIST_COMPOUND_POLYVINYL_ACETATE` | Polyvinyl Acetate |
| `NIST_COMPOUND_POLYVINYL_ALCOHOL` | Polyvinyl Alcohol |
| `NIST_COMPOUND_POLYVINYL_BUTYRAL` | Polyvinyl Butyral |
| `NIST_COMPOUND_POLYVINYL_CHLORIDE` | Polyvinyl Chloride |
| `NIST_COMPOUND_POLYVINYLIDENE_CHLORIDE_SARAN` | Polyvinylidene Chloride, Saran |
| `NIST_COMPOUND_POLYVINYLIDENE_FLUORIDE` | Polyvinylidene Fluoride |
| `NIST_COMPOUND_POLYVINYL_PYRROLIDONE` | Polyvinyl Pyrrolidone |
| `NIST_COMPOUND_POTASSIUM_IODIDE` | Potassium Iodide |
| `NIST_COMPOUND_POTASSIUM_OXIDE` | Potassium Oxide |
| `NIST_COMPOUND_PROPANE` | Propane |
| `NIST_COMPOUND_PROPANE_LIQUID` | Propane, Liquid |
| `NIST_COMPOUND_N_PROPYL_ALCOHOL` | N-Propyl Alcohol |
| `NIST_COMPOUND_PYRIDINE` | Pyridine |
| `NIST_COMPOUND_RUBBER_BUTYL` | Rubber, Butyl |
| `NIST_COMPOUND_RUBBER_NATURAL` | Rubber, Natural |
| `NIST_COMPOUND_RUBBER_NEOPRENE` | Rubber, Neoprene |
| `NIST_COMPOUND_SILICON_DIOXIDE` | Silicon Dioxide |
| `NIST_COMPOUND_SILVER_BROMIDE` | Silver Bromide |
| `NIST_COMPOUND_SILVER_CHLORIDE` | Silver Chloride |
| `NIST_COMPOUND_SILVER_HALIDES_IN_PHOTOGRAPHIC_EMULSION` | Silver Halides in Photographic Emulsion |
| `NIST_COMPOUND_SILVER_IODIDE` | Silver Iodide |
| `NIST_COMPOUND_SKIN_ICRP` | Skin (ICRP) |
| `NIST_COMPOUND_SODIUM_CARBONATE` | Sodium Carbonate |
| `NIST_COMPOUND_SODIUM_IODIDE` | Sodium Iodide |
| `NIST_COMPOUND_SODIUM_MONOXIDE` | Sodium Monoxide |
| `NIST_COMPOUND_SODIUM_NITRATE` | Sodium Nitrate |
| `NIST_COMPOUND_STILBENE` | Stilbene |
| `NIST_COMPOUND_SUCROSE` | Sucrose |
| `NIST_COMPOUND_TERPHENYL` | Terphenyl |
| `NIST_COMPOUND_TESTES_ICRP` | Testes (ICRP) |
| `NIST_COMPOUND_TETRACHLOROETHYLENE` | Tetrachloroethylene |
| `NIST_COMPOUND_THALLIUM_CHLORIDE` | Thallium Chloride |
| `NIST_COMPOUND_TISSUE_SOFT_ICRP` | Tissue, Soft (ICRP) |
| `NIST_COMPOUND_TISSUE_SOFT_ICRU_FOUR_COMPONENT` | Tissue, Soft (ICRU four-component) |
| `NIST_COMPOUND_TISSUE_EQUIVALENT_GAS_METHANE_BASED` | Tissue-Equivalent GAS (Methane based) |
| `NIST_COMPOUND_TISSUE_EQUIVALENT_GAS_PROPANE_BASED` | Tissue-Equivalent GAS (Propane based) |
| `NIST_COMPOUND_TITANIUM_DIOXIDE` | Titanium Dioxide |
| `NIST_COMPOUND_TOLUENE` | Toluene |
| `NIST_COMPOUND_TRICHLOROETHYLENE` | Trichloroethylene |
| `NIST_COMPOUND_TRIETHYL_PHOSPHATE` | Triethyl Phosphate |
| `NIST_COMPOUND_TUNGSTEN_HEXAFLUORIDE` | Tungsten Hexafluoride |
| `NIST_COMPOUND_URANIUM_DICARBIDE` | Uranium Dicarbide |
| `NIST_COMPOUND_URANIUM_MONOCARBIDE` | Uranium Monocarbide |
| `NIST_COMPOUND_URANIUM_OXIDE` | Uranium Oxide |
| `NIST_COMPOUND_UREA` | Urea |
| `NIST_COMPOUND_VALINE` | Valine |
| `NIST_COMPOUND_VITON_FLUOROELASTOMER` | Viton Fluoroelastomer |
| `NIST_COMPOUND_WATER_LIQUID` | Water, Liquid |
| `NIST_COMPOUND_WATER_VAPOR` | Water Vapor |
| `NIST_COMPOUND_XYLENE` | Xylene |

## Radionuclide macros

The functions `GetRadioNuclideDataByIndex` and `GetRadioNuclideDataByName` provide access to the X-ray and gamma intensity profiles of several commonly used radionuclides, obtained from the website of the Lawrence Berkeley National Laboratory.
The following table has two columns: the first for the macros that are intended to be used as argument to `GetRadioNuclideDataByIndex`, while the second contains the names that should be provided to the `GetRadioNuclideDataByName` function. The list of names in the second column is identical to the array of strings that can be queried using `GetRadioNuclideDataList`. 

| Radionuclide macros | Radionuclide name |
|:--------------------|:------------------|
| `RADIO_NUCLIDE_55FE ` | 55Fe |
| `RADIO_NUCLIDE_57CO ` | 57Co |
| `RADIO_NUCLIDE_109CD ` | 109Cd|
| `RADIO_NUCLIDE_125I ` | 125I |
| `RADIO_NUCLIDE_137CS ` | 137Cs |
| `RADIO_NUCLIDE_133BA ` | 133Ba |
| `RADIO_NUCLIDE_153GD ` | 153Gd |
| `RADIO_NUCLIDE_238PU ` | 238Pu |
| `RADIO_NUCLIDE_241AM ` | 241Am |
| `RADIO_NUCLIDE_244CM ` | 244Cm |