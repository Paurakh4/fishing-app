import { createFileRoute } from '@tanstack/react-router'
import { Card } from '../components/Card'
import { Input } from '../components/Input'
import { Search, Calendar, ArrowRight } from 'lucide-react'

export const Route = createFileRoute('/reports')({ component: ReportsScreen })

function ReportsScreen() {
  const reports = [
    { id: 1, title: 'Kenai River - Lower', region: 'Southcentral', date: 'July 15, 2026', species: 'Sockeye, Chinook', author: 'ADFG' },
    { id: 2, title: 'Russian River', region: 'Southcentral', date: 'July 14, 2026', species: 'Sockeye', author: 'ADFG' },
    { id: 3, title: 'Ship Creek', region: 'Southcentral', date: 'July 12, 2026', species: 'Chinook, Coho', author: 'ADFG' },
    { id: 4, title: 'Sitka Area', region: 'Southeast', date: 'July 10, 2026', species: 'Halibut, Rockfish', author: 'ADFG' },
    { id: 5, title: 'Bristol Bay', region: 'Southwest', date: 'July 09, 2026', species: 'Sockeye', author: 'ADFG' },
  ]

  return (
    <div className="p-4 pt-12 pb-24 max-w-md mx-auto">
      <h1 className="text-3xl font-bold mb-6 text-surface-900 tracking-tight">Fishing Reports</h1>
      
      <div className="mb-6 sticky top-4 z-20">
        <Input 
          placeholder="Search reports..." 
          icon={<Search size={20} />} 
          className="shadow-soft bg-white/90 backdrop-blur-md"
        />
      </div>

      <div className="flex gap-2 overflow-x-auto pb-4 -mx-4 px-4 no-scrollbar mb-2">
         {['All Regions', 'Southcentral', 'Southeast', 'Interior', 'Southwest'].map((region, i) => (
            <button 
              key={region}
              className={`whitespace-nowrap px-5 py-2.5 rounded-xl text-sm font-medium border transition-all ${i === 0 ? 'bg-primary-700 text-white border-primary-700 shadow-md shadow-primary-200' : 'bg-white text-surface-700 border-surface-200 shadow-sm'}`}
            >
              {region}
            </button>
         ))}
      </div>

      <div className="space-y-4">
        {reports.map((report) => (
          <Card key={report.id} className="active:scale-[0.98] transition-transform border border-surface-100 shadow-sm hover:shadow-md" onClick={() => {}}>
            <div className="flex justify-between items-start">
              <div>
                <span className="inline-block px-2.5 py-1 rounded-lg bg-surface-100 text-surface-600 text-[10px] font-bold mb-2 uppercase tracking-wide border border-surface-200">
                  {report.region}
                </span>
                <h3 className="text-lg font-bold text-surface-900 mb-1">{report.title}</h3>
                <div className="flex items-center gap-3 text-sm text-surface-500">
                  <span className="flex items-center gap-1.5"><Calendar size={14} /> {report.date}</span>
                </div>
              </div>
              <div className="bg-surface-100 p-2.5 rounded-full text-surface-400 group-hover:bg-primary-50 group-hover:text-primary-600 transition-colors">
                 <ArrowRight size={20} />
              </div>
            </div>
            <div className="mt-4 pt-4 border-t border-surface-100 flex justify-between items-center">
               <p className="text-sm font-medium text-surface-700">Target: <span className="text-primary-700">{report.species}</span></p>
               <span className="text-xs text-surface-400 font-medium">By {report.author}</span>
            </div>
          </Card>
        ))}
      </div>
    </div>
  )
}
