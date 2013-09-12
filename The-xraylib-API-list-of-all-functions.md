* **[Atomic weights](#atomicweight)**
* **[Cross sections](#crosssections)**
* **[Unpolarized differential scattering cross sections](#unpoldiffcs)**
* **[Polarized differential scattering cross sections](#poldiffcs)**
* **[Scattering factors](#scatteringfactors)**
* **[X-ray fluorescence line energies](#lineenergies)**
* **[X-ray fluorescence yields](#fluoryield)**
* **[Coster-Kronig transition probabilities](#coskrontransprob)**
* **[Absorption edge energies](#edgeenergies)**
* **[Jump factors](#jumpfactors)**
* **[X-ray fluorescence cross sections](#xrfcs)**
* **[Radiative rates](#radrate)**
* **[Non-radiative rates](#nonradrate)**
* **[Atomic level widths](#atomiclw)**
* **[Compton energy](#comptonenergy)**
* **[Refractive indices](#refractiveindex)**
* **[Compton profiles](#comptonprofile)**
* **[Electronic configurations](#electronicconfig)**
* **[Crystal diffraction](#crystaldiffraction)**
* **[Compound parser](#compoundparser)**

## <a id="atomicweight"></a>Atomic weights

	float AtomicWeight(int Z)
Given an element Z, returns its atomic weight

## <a id="crosssections"></a>Cross sections

	float CS_Total(int Z, float E)
	float CS_Photo(int Z, float E)
	float CS_Rayl(int Z, float E)
	float CS_Compt(int Z, float E)

Given an element Z and an energy E , these functions will return respectively the total absorption cross section, the photoionization cross section, the Rayleigh scattering cross section and the Compton scattering cross section, expressed in cm2/g.

	float CSb_Total(int Z, float E)
	float CSb_Photo(int Z, float E)
	float CSb_Rayl(int Z, float E)
	float CSb_Compt(int Z, float E)

Identical to the last four functions, but the cross section is returned expressed in barn/atom.

	float CS_KN(float E)

Given an energy E , returns the Total Klein-Nishina cross section expressed in barn.

	float CS_Photo_Partial(int Z, int shell, float E)

Given an element Z, shelltype shell and energy E , returns the partial photoionization cross section expressed in cm2/g.

	float CSb_Photo_Partial(int Z, int shell, float E)

Identical to the last function, but the cross section is returned in barn/electron.

	float CS_Total_Kissel(int Z, float E)
	float CSb_Total_Kissel(int Z, float E)

Identical to CS\_Total and CSb\_Total, but the photoionization contribution is calculated using the Kissel cross sections.

	float CS_Total_CP(const char compound[], float E)
	float CS_Photo_CP(const char compound[], float E)
	float CS_Rayl_CP(const char compound[], float E)
	float CS_Compt_CP(const char compound[], float E)
	float CSb_Total_CP(const char compound[], float E)
	float CSb_Photo_CP(const char compound[], float E)
	float CSb_Rayl_CP(const char compound[], float E)
	float CSb_Compt_CP(const char compound[], float E)
	float CS_Total_Kissel_CP(const char compound[], float E)
	float CSb_Total_Kissel_CP(const char compound[], float E)

Identical to the earlier mentioned functions, but require a chemical formula as first argument.

## <a id="unpoldiffcs"></a>Unpolarized differential scattering cross sections

	float DCS_Thoms(float theta)

Given a scattering polar angle theta , returns the Thomson differential cross section expressed in barn.

	float DCS_KN(float E, float theta)
	
Given an energy E and a scattering polar angle theta , returns the Klein-Nishina differential scattering cross section expressed in barn.

	float DCS_Rayl(int Z, float E, float theta)
	float DCS_Compt(int Z, float E, float theta)

Given an element Z, energy E and a scattering polar angle theta , returns respectively the differential Rayleigh and the differential Compton scattering cross section expressed in cm2/g/sterad.

	float DCSb_Rayl(int Z, float E, float theta)
	float DCSb_Compt(int Z, float E, float theta)

Identical to the last two functions, but the cross section is returned expressed in barn/atom/sterad.

	float DCS_Rayl_CP(const char compound[], float E, float theta)
	float DCS_Compt_CP(const char compound[], float E, float theta)
	float DCSb_Rayl_CP(const char compound[], float E, float theta)
	float DCSb_Compt_CP(const char compound[], float E, float theta)

Identical to the earlier mentioned functions, but these require a chemical compound as first argument.

## <a id="poldiffcs"></a>Polarized differential scattering cross sections

	float DCSP_Thoms(float theta, float phi)

Given a scattering polar angle theta and scattering azimuthal angle phi , returns the Thomson differential cross section for a polarized beam expressed in barn.

	float DCSP_KN(float E, float theta, float phi)

Given an energy E , a scattering polar angle theta and scattering azimuthal angle phi , returns the Klein-Nishina differential cross section for a polarized beam expressed in barn.

	float DCSP_Rayl(int Z, float E, float theta, float phi)
	float DCSP_Compt(int Z, float E, float theta, float phi)

Given an element E, an energy E , a scattering polar angle theta and scattering azimuthal angle phi , returns respectively the Rayleigh differential and Compton differential cross sections for a polarized beam expressed in cm2/g/sterad.

	float DCSPb_Rayl(int Z, float E, float theta, float phi)
	float DCSPb_Compt(int Z, float E, float theta, float phi)

Identical to the last two functions, but the cross section is returned expressed in barn/atom/sterad.

	float DCSP_Rayl_CP(const char compound[], float E, float theta, float phi)
	float DCSP_Compt_CP(const char compound[], float E, float theta, float phi)
	float DCSPb_Rayl_CP(const char compound[], float E, float theta, float phi)
	float DCSPb_Compt_CP(const char compound[], float E, float theta, float phi)

Identical to the earlier mentioned functions, but these require a chemical compound as first argument.

## <a id="scatteringfactors"></a>Scattering factors

	float  FF_Rayl(int Z, float q)

Given an element Z and a momentum transfer q, returns the atomic form factor for Rayleigh scattering.

	float  SF_Compt(int Z, float q)

Given an element Z and a momentum transfer q, returns the incoherent scattering function for Compton scattering.

	float  MomentTransf(float E, float theta)

Given an energy E and a scattering polar angle theta , returns the momentum transfer for X-ray photon scattering expressed in Angstrom-1.

	float Fi(int Z, float E)
	float Fii(int Z, float E)

Given an element Z and and energy E, returns respectively the anomalous scattering factors Fi and Fii.

## <a id="lineenergies"></a>X-ray fluorescence line energy

	float LineEnergy(int Z, int line)

Given an element Z and linetype line , returns the line energy of the requested line expressed in keV.

## <a id="fluoryield"></a>Fluorescence yield

	float  FluorYield(int Z, int shell)

Given an element Z and shelltype shell , returns the corresponding fluorescence yield .

## <a id="coskrontransprob"></a>Coster-Kronig transition probability

	float  CosKronTransProb(int Z, int trans)

Given an element Z and transition type trans , returns the corresponding Coster-Kronig transition probability.

## <a id="edgeenergies"></a>Absorption edge energy

	float EdgeEnergy(int Z, int shell)

Given an element Z and shelltype shell , returns the absorption edge energy expressed in keV.

## <a id="jumpfactors"></a>Jump factor

	float  JumpFactor(int Z, int shell)

Given an element Z and shelltype shell , returns the jump factor.

## <a id="xrfcs"></a>XRF cross sections

	float CS_FluorLine(int Z, int line, float E)

Given an element Z, a linetype line and an energy E , returns the XRF cross section expressed in cm2/g

	float CSb_FluorLine(int Z, int line, float E)

Identical to the latter, but returns the cross section expressed in barn/atom. The last two functions calculate the XRF cross sections assuming the jump factor approximation. We offer also XRF cross sections calculated using the partial photoelectric effect cross sections calculated by Kissel et al. The corresponding functions are:

	float CS_FluorLine_Kissel(int Z, int line, float E)
	float CSb_FluorLine_Kissel(int Z, int line, float E)

Recently we introduced XRF cross sections that take into account cascade effects, both those coming from radiative transitions and those from non-radiative transitions :

	float CS_FluorLine_Kissel_Cascade(int Z, int line, float E)
	float CSb_FluorLine_Kissel_Cascade(int Z, int line, float E)
	float CS_FluorLine_Kissel_Nonradiative_Cascade(int Z, int line, float E)
	float CSb_FluorLine_Kissel_Nonradiative_Cascade(int Z, int line, float E)
	float CS_FluorLine_Kissel_Radiative_Cascade(int Z, int line, float E)
	float CSb_FluorLine_Kissel_Radiative_Cascade(int Z, int line, float E)
	float CS_FluorLine_Kissel_no_Cascade(int Z, int line, float E)
	float CSb_FluorLine_Kissel_no_Cascade(int Z, int line, float E)

CS\_FluorLine\_Kissel and CbS\_FluorLine\_Kissel are mapped to resp. CS\_FluorLine\_Kissel\_Cascade and CSb\_FluorLine\_Kissel\_Cascade.
Using these functions, it is possible to examine the influence of the two different cascade types separately, but keep in mind that in reality they will always be occuring simultaneously.

## <a id="radrate"></a>Fractional radiative rate

	float RadRate(int Z, int line)

Given an element Z and a linetype line , returns the radiative rate.

## <a id="nonradrate"></a>Fractional non-radiative rate

	float AugerRate(int Z, int auger)

Given an element Z and an AUGER macro corresponding with the electons involved, returns the non-radiative rate.

## <a id="atomiclw"></a>Atomic level width

	float AtomicLevelWidth(int Z, int shell)

Given an element Z and a shell, returns the atomic level width in keV.

## <a id="comptonenergy"></a>Compton energy

	float ComptonEnergy(float E0, float theta)

Given an initial photon energy E0 and a scattering polar angle theta , returns the photon energy after Compton scattering.

## <a id="refractiveindex"></a>Refractive index

	float Refractive_Index_Re(const char compound[], float E, float density)
	float Refractive_Index_Im(const char compound[], float E, float density)

Given a chemical formula, energy E and a density , return respectively the real and imaginary parts of the refractive index.

## <a id="comptonprofile"></a>Compton profiles

	float ComptonProfile(int Z, float pz)

Given an element Z and a momentum pz, returns the Compton scattering profile.

	float ComptonProfile_Partial(int Z, int shell, float pz)

Given an element Z, a shelltype shell and a momentum pz, returns the subshell Compton scattering profile.

## <a id="electronicconfig"></a>Electronic configuration

	float ElectronConfig(int Z, int shell)

Given an element Z and a shelltype shell , returns the number of electrons the shell possesses.

## <a id="crystaldiffraction"></a>Crystal diffraction

	Crystal_Struct* Crystal_GetCrystal(const char* material, Crystal_Array* c_array)

Get a pointer to a Crystal\_Struct of a given material from c\_array
If c\_array is NULL then the official array of crystals is searched.
If not found, NULL is returned.
The c\_array argument is only used in C, C++ and Fortran. The other bindings support only the official array.

	float Bragg_angle (Crystal_Struct* crystal, float energy, int i_miller, int j_miller, int k_miller)

Computes the Bragg angle in radians for a given crystal, energy and Miller indices

	float Q_scattering_amplitude(Crystal_Struct* crystal, float energy, int i_miller, int j_miller, int k_miller, float rel_angle)
Computes the Q scattering amplitude for a given crystal, incident energy, Miller indices and relative angle.

	void Atomic_Factors (int Z, float energy, float q, float debye_factor, float* f0, float* f_primep, float* f_prime2)
Computes the atomic factors f0, f’ and f’‘ for a given element Z, incidence energy and Debye factor.
f0, f\_primep and f\_prime2 : pointers to floats in C, C++, Fortran and IDL BUT return values in Perl, Python and Lua!!

	Complex Crystal_F_H_StructureFactor (Crystal_Struct* crystal, float energy, int i_miller, int j_miller, int k_miller, float debye_factor, float rel_angle)

Computes the F\_H Structure factor for a given crystal and parameters. The return value is a complex number

	Complex Crystal_F_H_StructureFactor_Partial (Crystal_Struct* crystal, float energy, int i_miller, int j_miller, int k_miller, float debye_factor, float rel_angle, int f0_flag, int f_prime_flag, int f_prime2_flag)

See also Crystal\_F\_H\_StructureFactor
The Atomic structure factor has three terms:
 F = f0 + f’ + f’’
For each of these three terms, there is
a corresponding \*\_flag argument which controls
the numerical value used in computing F\_H:

\*\_flag = 0 &rarr; Set this term to 0.

\*\_flag = 1 &rarr; Set this term to 1. Only used for f0.

\*\_flag = 2 &rarr; Set this term to the value given.


	float Crystal_UnitCellVolume (Crystal_Struct* crystal)

Computes the unit cell volume for a given crystal. Structures obtained from the official array will have their volume in .volume

	float Crystal_dSpacing (Crystal_Struct* crystal, int i_miller, int j_miller, int k_miller)

Computes the d-spacing for a given crystal and Miller indices.
The routine assumes that if crystal.volume is nonzero then it holds a valid value. If (i,j,k) = (0,0,0) then zero is returned.
## <a id="compoundparser"></a>Compound parser

	int CompoundParser(const char compoundString[], struct compoundData *cd)
	
	struct compoundData {
		int nElements;
		int nAtomsAll;
		int *Elements;
		double *massFractions;
	};

The CompoundParser function will parse a chemical formula string and will put the results in a compoundData structure pointed to by cd. If successful, the function returns 1, otherwise 0. The cd structure must point to a valid location in memory.
Chemical formulas may contain (nested) brackets, followed by an integer subscript.
Examples of accepted formulas are: `H2O`, `Ca5(PO4)3F`.

The CompoundParser function operates differently in Python, Perl and Lua: the function returns the CompoundData structure instead of a status.
The allocated memory should be freed with FREE\_COMPOUND\_DATA(struct compoundData cd)

	char * AtomicNumberToSymbol(int Z)

The AtomicNumberToSymbol function returns a pointer to a string containing the element symbol. If an error occurred, the NULL string is returned. The string should be freed after usage with the xrlFree function.

	int SymbolToAtomicNumber(char *symbol)

The SymbolToAtomicNumber function returns the atomic number that corresponds with element symbol. If the element does not exist, 0 is returned.
