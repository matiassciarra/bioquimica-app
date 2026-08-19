const API_BASE_URL = process.env.NEXT_PUBLIC_API_URL || "http://localhost:8000/api/v1";

export interface Practice {
  id: number;
  code: string;
  name: string;
  ub_units: number;
  category?: string;
  preanalytical_instructions?: string;
  similarity?: number;
}

export interface LabConfig {
  id: number;
  ub_monetary_value: number;
  fixed_extraction_ub: number;
  lab_name: string;
  lab_mp: string;
}

export const api = {
  async searchPractices(query: string): Promise<Practice[]> {
    const res = await fetch(`${API_BASE_URL}/nomenclador/search?q=${encodeURIComponent(query)}`);
    if (!res.ok) throw new Error("Error fetching search results");
    return res.json();
  },
  
  async getConfig(): Promise<LabConfig> {
    const res = await fetch(`${API_BASE_URL}/config/`);
    if (!res.ok) throw new Error("Error fetching config");
    return res.json();
  },
  
  async updateConfig(ub_value: number): Promise<LabConfig> {
    const res = await fetch(`${API_BASE_URL}/config/`, {
      method: 'PUT',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ ub_monetary_value: ub_value })
    });
    if (!res.ok) throw new Error("Error updating config");
    return res.json();
  }
};
