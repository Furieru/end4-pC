// List of rows
const elements = [
    [
        { name: 'Hydrogen', symbol: 'H', number: 1, weight: 1.01, type: 'reactive_nonmetal' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: 'Helium', symbol: 'He', number: 2, weight: 4.00, type: 'noble_gas' },
    ],
    [
        { name: 'Lithium', symbol: 'Li', number: 3, weight: 6.94, type: 'alkali' },
        { name: 'Beryllium', symbol: 'Be', number: 4, weight: 9.01, type: 'alkaline_earth' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: 'Boron', symbol: 'B', number: 5, weight: 10.81, type: 'metalloid' },
        { name: 'Carbon', symbol: 'C', number: 6, weight: 12.01, type: 'reactive_nonmetal' },
        { name: 'Nitrogen', symbol: 'N', number: 7, weight: 14.01, type: 'reactive_nonmetal' },
        { name: 'Oxygen', symbol: 'O', number: 8, weight: 16, type: 'reactive_nonmetal' },
        { name: 'Fluorine', symbol: 'F', number: 9, weight: 19, type: 'reactive_nonmetal' },
        { name: 'Neon', symbol: 'Ne', number: 10, weight: 20.18, type: 'noble_gas' },


    ],
    [
        { name: 'Sodium', symbol: 'Na', number: 11, weight: 22.99, type: 'alkali' },
        { name: 'Magnesium', symbol: 'Mg', number: 12, weight: 24.31, type: 'alkaline_earth' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: 'Aluminum', symbol: 'Al', number: 13, weight: 26.98, type: 'post_transition' },
        { name: 'Silicon', symbol: 'Si', number: 14, weight: 28.09, type: 'metalloid' },
        { name: 'Phosphorus', symbol: 'P', number: 15, weight: 30.97, type: 'reactive_nonmetal' },
        { name: 'Sulfur', symbol: 'S', number: 16, weight: 32.07, type: 'reactive_nonmetal' },
        { name: 'Chlorine', symbol: 'Cl', number: 17, weight: 35.45, type: 'reactive_nonmetal' },
        { name: 'Argon', symbol: 'Ar', number: 18, weight: 39.95, type: 'noble_gas' },
    ],
    [
        { name: 'Potassium', symbol: 'K', number: 19, weight: 39.098, type: 'alkali' },
        { name: 'Calcium', symbol: 'Ca', number: 20, weight: 40.078, type: 'alkaline_earth' },
        { name: 'Scandium', symbol: 'Sc', number: 21, weight: 44.956, type: 'transition' },
        { name: 'Titanium', symbol: 'Ti', number: 22, weight: 47.87, type: 'transition' },
        { name: 'Vanadium', symbol: 'V', number: 23, weight: 50.94, type: 'transition' },
        { name: 'Chromium', symbol: 'Cr', number: 24, weight: 52, type: 'transition' },
        { name: 'Manganese', symbol: 'Mn', number: 25, weight: 54.94, type: 'transition' },
        { name: 'Iron', symbol: 'Fe', number: 26, weight: 55.85, type: 'transition' },
        { name: 'Cobalt', symbol: 'Co', number: 27, weight: 58.93, type: 'transition' },
        { name: 'Nickel', symbol: 'Ni', number: 28, weight: 58.69, type: 'transition' },
        { name: 'Copper', symbol: 'Cu', number: 29, weight: 63.55, type: 'transition' },
        { name: 'Zinc', symbol: 'Zn', number: 30, weight: 65.38, type: 'transition' },
        { name: 'Gallium', symbol: 'Ga', number: 31, weight: 69.72, type: 'post_transition' },
        { name: 'Germanium', symbol: 'Ge', number: 32, weight: 72.63, type: 'metalloid' },
        { name: 'Arsenic', symbol: 'As', number: 33, weight: 74.92, type: 'metalloid' },
        { name: 'Selenium', symbol: 'Se', number: 34, weight: 78.96, type: 'reactive_nonmetal' },
        { name: 'Bromine', symbol: 'Br', number: 35, weight: 79.904, type: 'reactive_nonmetal' },
        { name: 'Krypton', symbol: 'Kr', number: 36, weight: 83.8, type: 'noble_gas' },
    ],
    [
        { name: 'Rubidium', symbol: 'Rb', number: 37, weight: 85.47, type: 'alkali' },
        { name: 'Strontium', symbol: 'Sr', number: 38, weight: 87.62, type: 'alkaline_earth' },
        { name: 'Yttrium', symbol: 'Y', number: 39, weight: 88.91, type: 'transition' },
        { name: 'Zirconium', symbol: 'Zr', number: 40, weight: 91.22, type: 'transition' },
        { name: 'Niobium', symbol: 'Nb', number: 41, weight: 92.91, type: 'transition' },
        { name: 'Molybdenum', symbol: 'Mo', number: 42, weight: 95.94, type: 'transition' },
        { name: 'Technetium', symbol: 'Tc', number: 43, weight: 98, type: 'transition' },
        { name: 'Ruthenium', symbol: 'Ru', number: 44, weight: 101.07, type: 'transition' },
        { name: 'Rhodium', symbol: 'Rh', number: 45, weight: 102.91, type: 'transition' },
        { name: 'Palladium', symbol: 'Pd', number: 46, weight: 106.42, type: 'transition' },
        { name: 'Silver', symbol: 'Ag', number: 47, weight: 107.87, type: 'transition' },
        { name: 'Cadmium', symbol: 'Cd', number: 48, weight: 112.41, type: 'transition' },
        { name: 'Indium', symbol: 'In', number: 49, weight: 114.82, type: 'post_transition' },
        { name: 'Tin', symbol: 'Sn', number: 50, weight: 118.71, type: 'post_transition' },
        { name: 'Antimony', symbol: 'Sb', number: 51, weight: 121.76, type: 'metalloid' },
        { name: 'Tellurium', symbol: 'Te', number: 52, weight: 127.6, type: 'metalloid' },
        { name: 'Iodine', symbol: 'I', number: 53, weight: 126.9, type: 'reactive_nonmetal' },
        { name: 'Xenon', symbol: 'Xe', number: 54, weight: 131.29, type: 'noble_gas' },
    ],
    [
        { name: 'Cesium', symbol: 'Cs', number: 55, weight: 132.91, type: 'alkali' },
        { name: 'Barium', symbol: 'Ba', number: 56, weight: 137.33, type: 'alkaline_earth' },
        { name: 'Lanthanum', symbol: 'La', number: 57, weight: 138.91, type: 'lanthanoid' },
        { name: 'Hafnium', symbol: 'Hf', number: 72, weight: 178.49, type: 'transition' },
        { name: 'Tantalum', symbol: 'Ta', number: 73, weight: 180.95, type: 'transition' },
        { name: 'Tungsten', symbol: 'W', number: 74, weight: 183.84, type: 'transition' },
        { name: 'Rhenium', symbol: 'Re', number: 75, weight: 186.21, type: 'transition' },
        { name: 'Osmium', symbol: 'Os', number: 76, weight: 190.23, type: 'transition' },
        { name: 'Iridium', symbol: 'Ir', number: 77, weight: 192.22, type: 'transition' },
        { name: 'Platinum', symbol: 'Pt', number: 78, weight: 195.09, type: 'transition' },
        { name: 'Gold', symbol: 'Au', number: 79, weight: 196.97, type: 'transition' },
        { name: 'Mercury', symbol: 'Hg', number: 80, weight: 200.59, type: 'transition' },
        { name: 'Thallium', symbol: 'Tl', number: 81, weight: 204.38, type: 'post_transition' },
        { name: 'Lead', symbol: 'Pb', number: 82, weight: 207.2, type: 'post_transition' },
        { name: 'Bismuth', symbol: 'Bi', number: 83, weight: 208.98, type: 'post_transition' },
        { name: 'Polonium', symbol: 'Po', number: 84, weight: 209, type: 'post_transition' },
        { name: 'Astatine', symbol: 'At', number: 85, weight: 210, type: 'post_transition' },
        { name: 'Radon', symbol: 'Rn', number: 86, weight: 222, type: 'noble_gas' },
    ],
    [
        { name: 'Francium', symbol: 'Fr', number: 87, weight: 223, type: 'alkali' },
        { name: 'Radium', symbol: 'Ra', number: 88, weight: 226, type: 'alkaline_earth' },
        { name: 'Actinium', symbol: 'Ac', number: 89, weight: 227, type: 'actinoid' },
        { name: 'Rutherfordium', symbol: 'Rf', number: 104, weight: 267, type: 'transition' },
        { name: 'Dubnium', symbol: 'Db', number: 105, weight: 268, type: 'transition' },
        { name: 'Seaborgium', symbol: 'Sg', number: 106, weight: 271, type: 'transition' },
        { name: 'Bohrium', symbol: 'Bh', number: 107, weight: 272, type: 'transition' },
        { name: 'Hassium', symbol: 'Hs', number: 108, weight: 277, type: 'transition' },
        { name: 'Meitnerium', symbol: 'Mt', number: 109, weight: 278, type: 'transition' },
        { name: 'Darmstadtium', symbol: 'Ds', number: 110, weight: 281, type: 'transition' },
        { name: 'Roentgenium', symbol: 'Rg', number: 111, weight: 280, type: 'transition' },
        { name: 'Copernicium', symbol: 'Cn', number: 112, weight: 285, type: 'transition' },
        { name: 'Nihonium', symbol: 'Nh', number: 113, weight: 286, type: 'unknown' },
        { name: 'Flerovium', symbol: 'Fl', number: 114, weight: 289, type: 'unknown' },
        { name: 'Moscovium', symbol: 'Mc', number: 115, weight: 290, type: 'unknown' },
        { name: 'Livermorium', symbol: 'Lv', number: 116, weight: 293, type: 'unknown' },
        { name: 'Tennessine', symbol: 'Ts', number: 117, weight: 294, type: 'unknown' },
        { name: 'Oganesson', symbol: 'Og', number: 118, weight: 294, type: 'unknown' },
    ],
]

const series = [
    [
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: 'Cerium', symbol: 'Ce', number: 58, weight: 140.12, type: 'lanthanoid' },
        { name: 'Praseodymium', symbol: 'Pr', number: 59, weight: 140.91, type: 'lanthanoid' },
        { name: 'Neodymium', symbol: 'Nd', number: 60, weight: 144.24, type: 'lanthanoid' },
        { name: 'Promethium', symbol: 'Pm', number: 61, weight: 145, type: 'lanthanoid' },
        { name: 'Samarium', symbol: 'Sm', number: 62, weight: 150.36, type: 'lanthanoid' },
        { name: 'Europium', symbol: 'Eu', number: 63, weight: 151.96, type: 'lanthanoid' },
        { name: 'Gadolinium', symbol: 'Gd', number: 64, weight: 157.25, type: 'lanthanoid' },
        { name: 'Terbium', symbol: 'Tb', number: 65, weight: 158.93, type: 'lanthanoid' },
        { name: 'Dysprosium', symbol: 'Dy', number: 66, weight: 162.5, type: 'lanthanoid' },
        { name: 'Holmium', symbol: 'Ho', number: 67, weight: 164.93, type: 'lanthanoid' },
        { name: 'Erbium', symbol: 'Er', number: 68, weight: 167.26, type: 'lanthanoid' },
        { name: 'Thulium', symbol: 'Tm', number: 69, weight: 168.93, type: 'lanthanoid' },
        { name: 'Ytterbium', symbol: 'Yb', number: 70, weight: 173.04, type: 'lanthanoid' },
        { name: 'Lutetium', symbol: 'Lu', number: 71, weight: 174.97, type: 'lanthanoid' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
    ],
    [
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
        { name: 'Thorium', symbol: 'Th', number: 90, weight: 232.04, type: 'actinoid' },
        { name: 'Protactinium', symbol: 'Pa', number: 91, weight: 231.04, type: 'actinoid' },
        { name: 'Uranium', symbol: 'U', number: 92, weight: 238.03, type: 'actinoid' },
        { name: 'Neptunium', symbol: 'Np', number: 93, weight: 237, type: 'actinoid' },
        { name: 'Plutonium', symbol: 'Pu', number: 94, weight: 244, type: 'actinoid' },
        { name: 'Americium', symbol: 'Am', number: 95, weight: 243, type: 'actinoid' },
        { name: 'Curium', symbol: 'Cm', number: 96, weight: 247, type: 'actinoid' },
        { name: 'Berkelium', symbol: 'Bk', number: 97, weight: 247, type: 'actinoid' },
        { name: 'Californium', symbol: 'Cf', number: 98, weight: 251, type: 'actinoid' },
        { name: 'Einsteinium', symbol: 'Es', number: 99, weight: 252, type: 'actinoid' },
        { name: 'Fermium', symbol: 'Fm', number: 100, weight: 257, type: 'actinoid' },
        { name: 'Mendelevium', symbol: 'Md', number: 101, weight: 258, type: 'actinoid' },
        { name: 'Nobelium', symbol: 'No', number: 102, weight: 259, type: 'actinoid' },
        { name: 'Lawrencium', symbol: 'Lr', number: 103, weight: 262, type: 'actinoid' },
        { name: '', symbol: '', number: -1, weight: 0, type: 'empty' },
    ],
];

const categoryList = [
    { id: 'all', name: '全部', nameEn: 'All' },
    { id: 'alkali', name: '碱金属', nameEn: 'Alkali' },
    { id: 'alkaline_earth', name: '碱土金属', nameEn: 'Alkaline Earth' },
    { id: 'transition', name: '过渡金属', nameEn: 'Transition' },
    { id: 'lanthanoid', name: '镧系元素', nameEn: 'Lanthanoids' },
    { id: 'actinoid', name: '锕系元素', nameEn: 'Actinoids' },
    { id: 'post_transition', name: '后过渡金属', nameEn: 'Post-transition' },
    { id: 'metalloid', name: '类金属', nameEn: 'Metalloids' },
    { id: 'reactive_nonmetal', name: '非金属', nameEn: 'Nonmetals' },
    { id: 'noble_gas', name: '稀有气体', nameEn: 'Noble Gases' }
];

const niceTypes = {
    'alkali': "Alkali metal (碱金属)",
    'alkaline_earth': "Alkaline earth metal (碱土金属)",
    'transition': "Transition metal (过渡金属)",
    'lanthanoid': "Lanthanoid (镧系元素)",
    'actinoid': "Actinoid (锕系元素)",
    'post_transition': "Post-transition metal (后过渡金属)",
    'metalloid': "Metalloid (类金属)",
    'reactive_nonmetal': "Reactive nonmetal (活性非金属)",
    'noble_gas': "Noble gas (稀有气体)",
    'unknown': "Unknown properties (未知性质)",
    // Backward compatibility
    'metal': "Metal",
    'nonmetal': "Nonmetal",
    'noblegas': "Noble gas",
    'lanthanum': "Lanthanoid",
    'actinium': "Actinoid"
};

function getColor(type, isDark) {
    if (isDark) {
        switch (type) {
            case 'alkali':             return "#244D57";
            case 'alkaline_earth':    return "#622E39";
            case 'transition':        return "#433C65";
            case 'lanthanoid':
            case 'lanthanum':         return "#004A77";
            case 'actinoid':
            case 'actinium':          return "#613B28";
            case 'post_transition':   return "#2F4D47";
            case 'metalloid':         return "#523E1B";
            case 'reactive_nonmetal':
            case 'nonmetal':          return "#2A4165";
            case 'noble_gas':
            case 'noblegas':          return "#623842";
            case 'unknown':           return "#46474C";
            default:                  return "#33343A";
        }
    } else {
        switch (type) {
            case 'alkali':             return "#BFEAF2";
            case 'alkaline_earth':    return "#FFD8DE";
            case 'transition':        return "#E4DFFF";
            case 'lanthanoid':
            case 'lanthanum':         return "#CCE5FF";
            case 'actinoid':
            case 'actinium':          return "#FFDBCB";
            case 'post_transition':   return "#C2EBE1";
            case 'metalloid':         return "#FFDF9E";
            case 'reactive_nonmetal':
            case 'nonmetal':          return "#D4E3FF";
            case 'noble_gas':
            case 'noblegas':          return "#FFD8DF";
            case 'unknown':           return "#E1E2E8";
            default:                  return "#E0E0E6";
        }
    }
}

function getOnColor(type, isDark) {
    if (isDark) {
        switch (type) {
            case 'alkali':             return "#C7EFF6";
            case 'alkaline_earth':    return "#FFD9DF";
            case 'transition':        return "#E5DFFF";
            case 'lanthanoid':
            case 'lanthanum':         return "#CBE6FF";
            case 'actinoid':
            case 'actinium':          return "#FFDBCB";
            case 'post_transition':   return "#BBF0E4";
            case 'metalloid':         return "#FFE08A";
            case 'reactive_nonmetal':
            case 'nonmetal':          return "#D3E4FF";
            case 'noble_gas':
            case 'noblegas':          return "#FFD9E1";
            case 'unknown':           return "#E3E2E6";
            default:                  return "#E6E1E5";
        }
    } else {
        switch (type) {
            case 'alkali':             return "#00363F";
            case 'alkaline_earth':    return "#3B0716";
            case 'transition':        return "#191238";
            case 'lanthanoid':
            case 'lanthanum':         return "#003253";
            case 'actinoid':
            case 'actinium':          return "#381608";
            case 'post_transition':   return "#053730";
            case 'metalloid':         return "#2A1D00";
            case 'reactive_nonmetal':
            case 'nonmetal':          return "#003258";
            case 'noble_gas':
            case 'noblegas':          return "#3A0917";
            case 'unknown':           return "#191C20";
            default:                  return "#1C1B1F";
        }
    }
}
