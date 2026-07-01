import { createFileRoute } from '@tanstack/react-router'
import { Card } from '../components/Card'
import { Button } from '../components/Button'
import { QrCode, Download, Share2, Plus } from 'lucide-react'

export const Route = createFileRoute('/license')({ component: LicenseScreen })

function LicenseScreen() {
  return (
    <div className="p-4 pt-12 pb-24 max-w-md mx-auto">
      <h1 className="text-3xl font-bold mb-6 text-surface-900 tracking-tight">My Licenses</h1>
      
      {/* License Card */}
      <div className="relative bg-gradient-to-br from-primary-700 to-primary-900 rounded-[2rem] p-6 text-white shadow-xl shadow-primary-200 mb-8 overflow-hidden aspect-[1.58/1] transition-transform hover:scale-[1.02] duration-500">
         {/* Background Decoration */}
         <div className="absolute top-0 right-0 w-64 h-64 bg-white opacity-5 rounded-full -mr-20 -mt-20 blur-3xl"></div>
         <div className="absolute bottom-0 left-0 w-48 h-48 bg-secondary-500 opacity-10 rounded-full -ml-10 -mb-10 blur-3xl"></div>
         
         {/* Card Content */}
         <div className="relative z-10 flex flex-col h-full justify-between">
            <div className="flex justify-between items-start">
               <div>
                  <p className="text-primary-200 text-xs font-bold tracking-[0.2em] uppercase mb-1">State of Alaska</p>
                  <h2 className="text-xl font-bold">Sport Fishing License</h2>
               </div>
               <div className="bg-white/10 p-2 rounded-xl backdrop-blur-sm border border-white/10">
                  {/* Placeholder for State Seal */}
                  <div className="w-8 h-8 rounded-full bg-white/20 flex items-center justify-center text-[8px] font-bold text-center leading-tight">
                    AK
                  </div> 
               </div>
            </div>
            
            <div className="flex gap-5 items-end">
               <div className="bg-white p-2.5 rounded-xl shadow-lg">
                  <QrCode className="text-black" size={64} />
               </div>
               <div className="flex-1">
                  <p className="text-primary-200 text-[10px] uppercase mb-0.5 tracking-wider">Licensee</p>
                  <p className="font-bold text-xl mb-3">John Doe</p>
                  
                  <div className="flex justify-between items-end">
                     <div>
                        <p className="text-primary-200 text-[10px] uppercase mb-0.5 tracking-wider">Expires</p>
                        <p className="font-medium text-lg">Dec 31, 2026</p>
                     </div>
                     <span className="bg-green-500/90 backdrop-blur-sm text-white text-[10px] font-bold px-2.5 py-1 rounded-md shadow-sm border border-green-400/30">ACTIVE</span>
                  </div>
               </div>
            </div>
         </div>
      </div>

      <div className="grid grid-cols-2 gap-4 mb-8">
         <Button variant="tonal" className="h-auto py-4 flex-col gap-2 rounded-3xl bg-surface-100 hover:bg-surface-200 border-none">
            <Download size={24} className="text-primary-700" />
            <span className="text-sm font-medium">Save PDF</span>
         </Button>
         <Button variant="tonal" className="h-auto py-4 flex-col gap-2 rounded-3xl bg-surface-100 hover:bg-surface-200 border-none">
            <Share2 size={24} className="text-primary-700" />
            <span className="text-sm font-medium">Share</span>
         </Button>
      </div>

      <div className="flex justify-between items-center mb-4 px-2">
         <h3 className="text-lg font-bold text-surface-900">Stamps & Permits</h3>
         <Button variant="text" size="sm" className="!px-0 text-primary-700 font-bold">Manage</Button>
      </div>

      <Card className="!p-4 border border-surface-200 flex items-center gap-4 mb-4 shadow-sm">
          <div className="w-14 h-14 rounded-2xl bg-accent-100 flex items-center justify-center text-accent-700 font-bold text-xl">
             KS
          </div>
          <div className="flex-1">
             <h4 className="font-bold text-surface-900 text-lg">King Salmon Stamp</h4>
             <p className="text-sm text-surface-500">Valid through Dec 31, 2026</p>
          </div>
          <div className="w-3 h-3 rounded-full bg-green-500 shadow-[0_0_0_4px_rgba(76,175,80,0.2)]"></div>
      </Card>
      
      <Button variant="secondary" fullWidth icon={<Plus size={20} />} className="mt-6 border border-secondary-200 bg-secondary-100 text-secondary-800 hover:bg-secondary-200 h-14 text-lg shadow-sm">
         Buy New License
      </Button>
    </div>
  )
}
