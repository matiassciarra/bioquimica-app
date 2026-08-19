import jsPDF from "jspdf";
import autoTable from "jspdf-autotable";
import { Practice, LabConfig } from "./api";

export interface PatientData {
  name: string;
  date: string;
  socialWork: string;
  affiliateNumber: string;
}

export interface PdfData {
  patient: PatientData;
  practices: Practice[];
  config: LabConfig;
  totals: {
    totalUB: number;
    fixedExtractionUB: number;
    grandTotalUB: number;
    grandTotalMoney: number;
  };
}

export const generateBudgetPdf = async (data: PdfData) => {
  const doc = new jsPDF();
  const { patient, practices, config, totals } = data;

  // 1. Logo and Header
  // Since we're in the browser, we can load the image from the public folder
  try {
    const imgData = await getBase64ImageFromUrl("/logo_rebeca.png");
    // Calculate aspect ratio to fit the logo properly (assuming typical logo size, adjust as needed)
    doc.addImage(imgData, 'PNG', 14, 10, 40, 20); 
  } catch (e) {
    console.warn("Could not load logo for PDF", e);
  }

  // Header Title
  doc.setFont("helvetica", "bold");
  doc.setFontSize(18);
  doc.text("PRESUPUESTO BIOQUÍMICO", doc.internal.pageSize.width / 2, 20, { align: "center" });
  
  doc.setFont("helvetica", "normal");
  doc.setFontSize(10);
  doc.text("NBU 2024 — FEBICO", doc.internal.pageSize.width / 2, 26, { align: "center" });

  // 2. Patient Info Section
  doc.setFontSize(11);
  const startY = 40;
  
  // Column 1
  doc.setFont("helvetica", "bold");
  doc.text("Paciente:", 14, startY);
  doc.setFont("helvetica", "normal");
  doc.text(patient.name || "-", 35, startY);

  doc.setFont("helvetica", "bold");
  doc.text("Obra social:", 14, startY + 8);
  doc.setFont("helvetica", "normal");
  doc.text(patient.socialWork || "-", 40, startY + 8);

  // Column 2
  const col2X = 130;
  doc.setFont("helvetica", "bold");
  doc.text("Fecha:", col2X, startY);
  doc.setFont("helvetica", "normal");
  doc.text(patient.date || "-", col2X + 15, startY);

  doc.setFont("helvetica", "bold");
  doc.text("Afiliado:", col2X, startY + 8);
  doc.setFont("helvetica", "normal");
  doc.text(patient.affiliateNumber || "-", col2X + 18, startY + 8);

  // 3. Table
  const tableData = practices.map(p => [
    p.code,
    p.name,
    p.ub_units.toString(),
    `$${(p.ub_units * config.ub_monetary_value).toLocaleString('es-AR', { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`
  ]);

  // Add Fixed Extraction Row if there are practices
  if (practices.length > 0) {
    tableData.push([
      "0000", // or whatever fixed code
      "Acto Bioquímico (Fijo)",
      totals.fixedExtractionUB.toString(),
      `$${(totals.fixedExtractionUB * config.ub_monetary_value).toLocaleString('es-AR', { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`
    ]);
  }

  autoTable(doc, {
    startY: startY + 16,
    head: [['Código', 'Práctica', 'UB', 'Importe']],
    body: tableData,
    theme: 'grid',
    headStyles: { fillColor: [40, 116, 166], textColor: 255, fontStyle: 'bold' },
    alternateRowStyles: { fillColor: [245, 245, 245] },
    columnStyles: {
      0: { cellWidth: 30 },
      1: { cellWidth: 'auto' },
      2: { cellWidth: 20, halign: 'right' },
      3: { cellWidth: 40, halign: 'right' },
    },
    styles: { fontSize: 10, cellPadding: 4 }
  });

  // 4. Footer & Totals
  const finalY = (doc as any).lastAutoTable.finalY + 10;
  
  doc.setFontSize(11);
  doc.setFont("helvetica", "normal");
  doc.text("Valor Unidad Bioquímica (UB)", 14, finalY);
  doc.text(`$${config.ub_monetary_value.toLocaleString('es-AR', { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`, doc.internal.pageSize.width - 14, finalY, { align: "right" });

  doc.text("Total de unidades", 14, finalY + 8);
  doc.text(`${totals.grandTotalUB.toFixed(2)} UB`, doc.internal.pageSize.width - 14, finalY + 8, { align: "right" });

  // Divider line
  doc.setDrawColor(40, 116, 166);
  doc.setLineWidth(0.5);
  doc.line(14, finalY + 12, doc.internal.pageSize.width - 14, finalY + 12);

  // GRAND TOTAL
  doc.setFont("helvetica", "bold");
  doc.setFontSize(16);
  doc.text("TOTAL", 14, finalY + 22);
  doc.text(`$${totals.grandTotalMoney.toLocaleString('es-AR', { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`, doc.internal.pageSize.width - 14, finalY + 22, { align: "right" });

  // Note
  doc.setFont("helvetica", "normal");
  doc.setFontSize(9);
  doc.setTextColor(100, 100, 100);
  doc.text(`Valor de la Unidad Bioquímica: $${config.ub_monetary_value}. Se incluye Acto Bioquímico de ${totals.fixedExtractionUB} UB.`, 14, finalY + 32);

  // Save PDF
  doc.save(`Presupuesto_${patient.name.replace(/\s+/g, '_') || 'Bioquimico'}.pdf`);
};

// Helper to convert image URL to base64 for jsPDF
function getBase64ImageFromUrl(url: string): Promise<string> {
  return new Promise((resolve, reject) => {
    const img = new Image();
    img.crossOrigin = 'Anonymous';
    img.onload = () => {
      const canvas = document.createElement('canvas');
      canvas.width = img.width;
      canvas.height = img.height;
      const ctx = canvas.getContext('2d');
      if (!ctx) return reject('No 2d context');
      
      // Fill background with white to avoid transparent pixels turning black in JPEG
      ctx.fillStyle = '#FFFFFF';
      ctx.fillRect(0, 0, canvas.width, canvas.height);
      
      ctx.drawImage(img, 0, 0);
      resolve(canvas.toDataURL('image/jpeg'));
    };
    img.onerror = reject;
    img.src = url;
  });
}
