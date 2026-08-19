"use client";

import { useState, useEffect } from "react";
import { Search, Plus, Trash2, Settings, FileText, Download } from "lucide-react";
import { api, Practice, LabConfig } from "@/lib/api";
import { generateBudgetPdf, PatientData } from "@/lib/pdfGenerator";

const OBRAS_SOCIALES = [
  "Particular",
  "OSPECOR",
  "OSDE",
  "PAMI",
  "Swiss Medical",
  "Galeno",
  "Sancor Salud",
  "APROSS"
];

export default function Home() {
  const [config, setConfig] = useState<LabConfig | null>(null);
  
  // Search state
  const [searchQuery, setSearchQuery] = useState("");
  const [searchResults, setSearchResults] = useState<Practice[]>([]);
  const [selectedPractices, setSelectedPractices] = useState<Practice[]>([]);
  
  // Settings state
  const [isSettingsOpen, setIsSettingsOpen] = useState(false);
  const [tempUbValue, setTempUbValue] = useState("");

  // Patient Form state
  const [patientData, setPatientData] = useState<PatientData>({
    name: "",
    date: new Date().toLocaleDateString('es-AR'),
    socialWork: "Particular",
    affiliateNumber: ""
  });

  useEffect(() => {
    loadConfig();
  }, []);

  const loadConfig = async () => {
    try {
      const data = await api.getConfig();
      setConfig(data);
      setTempUbValue(data.ub_monetary_value.toString());
    } catch (error) {
      console.error("Failed to load config", error);
    }
  };

  const handleSearch = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const q = e.target.value;
    setSearchQuery(q);
    
    if (q.length >= 2) {
      try {
        const results = await api.searchPractices(q);
        setSearchResults(results.slice(0, 5));
      } catch (error) {
        console.error("Search failed", error);
      }
    } else {
      setSearchResults([]);
    }
  };

  const addPractice = (practice: Practice) => {
    if (!selectedPractices.find(p => p.id === practice.id)) {
      setSelectedPractices([...selectedPractices, practice]);
    }
    setSearchQuery("");
    setSearchResults([]);
  };

  const removePractice = (id: number) => {
    setSelectedPractices(selectedPractices.filter(p => p.id !== id));
  };

  const saveConfig = async () => {
    try {
      const val = parseFloat(tempUbValue);
      if (val > 0) {
        const updated = await api.updateConfig(val);
        setConfig(updated);
        setIsSettingsOpen(false);
      }
    } catch (error) {
      alert("Error al guardar la configuración");
    }
  };

  const handlePatientChange = (e: React.ChangeEvent<HTMLInputElement | HTMLSelectElement>) => {
    const { name, value } = e.target;
    setPatientData(prev => ({ ...prev, [name]: value }));
  };

  const handleDownloadPDF = async () => {
    if (!config) return;
    
    const totalUB = selectedPractices.reduce((acc, curr) => acc + curr.ub_units, 0);
    const fixedExtractionUB = selectedPractices.length > 0 ? (config.fixed_extraction_ub || 0) : 0;
    const grandTotalUB = totalUB + fixedExtractionUB;
    const grandTotalMoney = grandTotalUB * config.ub_monetary_value;

    await generateBudgetPdf({
      patient: patientData,
      practices: selectedPractices,
      config,
      totals: { totalUB, fixedExtractionUB, grandTotalUB, grandTotalMoney }
    });
  };

  // Calculations
  const totalUB = selectedPractices.reduce((acc, curr) => acc + curr.ub_units, 0);
  const fixedExtractionUB = selectedPractices.length > 0 ? (config?.fixed_extraction_ub || 0) : 0;
  const grandTotalUB = totalUB + fixedExtractionUB;
  const grandTotalMoney = grandTotalUB * (config?.ub_monetary_value || 0);

  return (
    <div className="space-y-6 pb-20">
      
      {/* Top Bar with Settings */}
      <div className="flex flex-col md:flex-row justify-between items-start md:items-center bg-white p-4 rounded-xl shadow-sm border border-slate-200 gap-4">
        <div className="flex items-center gap-2">
          <FileText className="text-sky-600" size={28} />
          <h2 className="text-xl md:text-2xl font-bold text-slate-800">Calculadora de Presupuestos</h2>
        </div>
        <button 
          onClick={() => setIsSettingsOpen(true)}
          className="w-full md:w-auto flex items-center justify-center gap-2 text-slate-600 hover:text-sky-700 font-semibold bg-slate-100 hover:bg-sky-50 px-4 py-3 md:py-2 rounded-lg transition-colors"
        >
          <Settings size={24} />
          <span>Configuración (UB: ${config?.ub_monetary_value})</span>
        </button>
      </div>

      {/* Main Layout Grid */}
      <div className="grid md:grid-cols-12 gap-8">
        
        {/* Left Column: Form, Search & List */}
        <div className="md:col-span-7 space-y-6">
          
          {/* Patient Form */}
          <div className="bg-white p-6 rounded-2xl shadow-sm border border-slate-200">
            <h3 className="text-xl font-bold mb-4 text-slate-800 border-b border-slate-100 pb-2">Datos del Paciente</h3>
            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div>
                <label className="block text-sm font-bold text-slate-600 mb-1">Nombre y Apellido</label>
                <input 
                  type="text" 
                  name="name"
                  value={patientData.name}
                  onChange={handlePatientChange}
                  className="w-full p-3 text-lg border-2 border-slate-200 rounded-lg focus:border-sky-500 outline-none transition-colors"
                  placeholder="Ej. Ana Paula Zarate"
                />
              </div>
              <div>
                <label className="block text-sm font-bold text-slate-600 mb-1">Fecha</label>
                <input 
                  type="text" 
                  name="date"
                  value={patientData.date}
                  onChange={handlePatientChange}
                  className="w-full p-3 text-lg border-2 border-slate-200 rounded-lg focus:border-sky-500 outline-none transition-colors"
                />
              </div>
              <div>
                <label className="block text-sm font-bold text-slate-600 mb-1">Obra Social</label>
                <input 
                  type="text"
                  name="socialWork"
                  list="obras-sociales-list"
                  value={patientData.socialWork}
                  onChange={handlePatientChange}
                  className="w-full p-3 text-lg border-2 border-slate-200 rounded-lg focus:border-sky-500 outline-none transition-colors bg-white"
                  placeholder="Selecciona o escribe..."
                  autoComplete="off"
                />
                <datalist id="obras-sociales-list">
                  {OBRAS_SOCIALES.map(os => (
                    <option key={os} value={os} />
                  ))}
                </datalist>
              </div>
              <div>
                <label className="block text-sm font-bold text-slate-600 mb-1">N° de Afiliado</label>
                <input 
                  type="text" 
                  name="affiliateNumber"
                  value={patientData.affiliateNumber}
                  onChange={handlePatientChange}
                  disabled={patientData.socialWork === "Particular"}
                  className="w-full p-3 text-lg border-2 border-slate-200 rounded-lg focus:border-sky-500 outline-none transition-colors disabled:bg-slate-100 disabled:text-slate-400"
                  placeholder={patientData.socialWork === "Particular" ? "No aplica" : "Ej. 43572/34"}
                />
              </div>
            </div>
          </div>

          {/* Search Bar */}
          <div className="bg-white p-6 md:p-8 rounded-2xl shadow-sm border border-slate-200 relative">
            <label className="block text-xl font-bold mb-3 text-slate-800">
              Agregar Práctica (Código o Nombre)
            </label>
            <div className="relative">
              <div className="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                <Search className="text-slate-400" size={28} />
              </div>
              <input 
                type="text" 
                value={searchQuery}
                onChange={handleSearch}
                className="w-full p-4 text-xl border-2 border-slate-300 rounded-xl focus:border-sky-500 focus:ring-4 focus:ring-sky-100 outline-none transition-all shadow-sm pl-14"
                placeholder="Ej. 0660 o Hemograma..."
                autoComplete="off"
              />
            </div>
            
            {/* Search Dropdown */}
            {searchResults.length > 0 && (
              <div className="absolute z-10 w-full mt-2 bg-white rounded-xl shadow-lg border-2 border-sky-100 overflow-hidden">
                {searchResults.map(p => (
                  <button 
                    key={p.id}
                    onClick={() => addPractice(p)}
                    className="w-full text-left p-4 hover:bg-sky-50 border-b border-slate-100 last:border-0 flex justify-between items-center transition-colors"
                  >
                    <div>
                      <div className="font-bold text-lg text-slate-800">{p.code} - {p.name}</div>
                      <div className="text-slate-500">{p.ub_units} UB</div>
                    </div>
                    <Plus className="text-sky-600" size={24} />
                  </button>
                ))}
              </div>
            )}
          </div>

          <div className="bg-white p-6 md:p-8 rounded-2xl shadow-sm border border-slate-200">
            <h3 className="text-2xl font-bold mb-4 flex items-center gap-2 text-slate-800">
              Prácticas Seleccionadas
              <span className="bg-sky-100 text-sky-800 text-sm py-1 px-3 rounded-full">{selectedPractices.length}</span>
            </h3>
            
            {selectedPractices.length === 0 ? (
              <div className="text-center py-12 text-slate-400 bg-slate-50 rounded-xl border-2 border-dashed border-slate-200">
                No hay prácticas seleccionadas. Utiliza el buscador de arriba.
              </div>
            ) : (
              <ul className="space-y-3">
                {selectedPractices.map(p => (
                  <li key={p.id} className="flex justify-between items-center p-4 bg-slate-50 rounded-xl border border-slate-200">
                    <div className="flex-1">
                      <div className="font-bold text-lg">{p.code} - {p.name}</div>
                      <div className="text-sky-700 font-semibold">{p.ub_units} UB</div>
                    </div>
                    <button 
                      onClick={() => removePractice(p.id)}
                      className="p-3 text-slate-400 hover:text-red-600 hover:bg-red-50 rounded-lg transition-colors"
                      title="Eliminar"
                    >
                      <Trash2 size={24} />
                    </button>
                  </li>
                ))}
              </ul>
            )}
          </div>
        </div>

        {/* Right Column: Total Budget */}
        <div className="md:col-span-5">
          <div className="bg-sky-700 text-white p-6 md:p-8 rounded-2xl shadow-lg sticky top-6">
            <h3 className="text-2xl font-bold mb-6 border-b border-sky-600 pb-4">Resumen del Presupuesto</h3>
            
            <div className="space-y-4 text-lg">
              <div className="flex justify-between items-center text-sky-100">
                <span>Subtotal UB (Prácticas)</span>
                <span className="font-bold">{totalUB.toFixed(2)} UB</span>
              </div>
              <div className="flex justify-between items-center text-sky-100">
                <span>Acto Bioquímico (Fijo)</span>
                <span className="font-bold">{fixedExtractionUB.toFixed(2)} UB</span>
              </div>
              
              <div className="border-t border-sky-500 my-4 pt-4"></div>
              
              <div className="flex justify-between items-center text-xl">
                <span>Total UB</span>
                <span className="font-bold">{grandTotalUB.toFixed(2)} UB</span>
              </div>
              <div className="flex justify-between items-center text-sky-200 text-base">
                <span>Valor del UB</span>
                <span>x ${config?.ub_monetary_value}</span>
              </div>
              
              <div className="bg-white text-sky-900 p-6 rounded-xl mt-6 text-center shadow-inner">
                <div className="text-lg font-bold uppercase tracking-wider text-slate-500 mb-1">Total a Pagar</div>
                <div className="text-5xl font-extrabold mb-6">
                  ${grandTotalMoney.toLocaleString('es-AR', { minimumFractionDigits: 2, maximumFractionDigits: 2 })}
                </div>
                
                <button 
                  onClick={handleDownloadPDF}
                  disabled={selectedPractices.length === 0}
                  className="w-full flex items-center justify-center gap-2 bg-sky-600 text-white font-bold py-4 px-6 rounded-lg shadow-sm hover:bg-sky-700 active:bg-sky-800 transition-colors disabled:opacity-50 disabled:cursor-not-allowed"
                >
                  <Download size={24} />
                  Generar Presupuesto PDF
                </button>
              </div>
            </div>
          </div>
        </div>

      </div>

      {/* Settings Modal */}
      {isSettingsOpen && (
        <div className="fixed inset-0 bg-slate-900/50 flex items-center justify-center p-4 z-50">
          <div className="bg-white rounded-2xl p-8 max-w-md w-full shadow-2xl">
            <h2 className="text-2xl font-bold mb-6 text-slate-800">Configuración del Sistema</h2>
            
            <div className="space-y-6">
              <div>
                <label className="block text-lg font-bold mb-2 text-slate-700">Valor Monetario del UB ($)</label>
                <input 
                  type="number"
                  value={tempUbValue}
                  onChange={(e) => setTempUbValue(e.target.value)}
                  className="w-full p-4 text-xl border-2 border-slate-300 rounded-xl focus:border-sky-500 focus:ring-4 focus:ring-sky-100 outline-none transition-all shadow-sm text-center font-bold text-2xl text-sky-700"
                  step="0.01"
                />
                <p className="text-slate-500 mt-2">Este valor se multiplicará por el total de las Unidades Bioquímicas para obtener el precio final.</p>
              </div>
              
              <div className="flex gap-4 pt-4 border-t border-slate-100">
                <button 
                  onClick={() => setIsSettingsOpen(false)}
                  className="flex-1 py-3 px-4 bg-slate-100 text-slate-700 font-bold rounded-lg hover:bg-slate-200 transition-colors text-lg"
                >
                  Cancelar
                </button>
                <button 
                  onClick={saveConfig}
                  className="flex-1 bg-sky-600 text-white font-bold py-3 px-6 rounded-lg shadow-sm hover:bg-sky-700 active:bg-sky-800 transition-colors focus:ring-4 focus:ring-sky-200 outline-none text-lg"
                >
                  Guardar Cambios
                </button>
              </div>
            </div>
          </div>
        </div>
      )}

    </div>
  );
}
