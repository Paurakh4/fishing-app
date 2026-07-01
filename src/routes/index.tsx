import { createFileRoute } from '@tanstack/react-router'
import { Card } from '../components/Card'
import { Button } from '../components/Button'
import { Search, MapPin, Navigation, Filter, Layers } from 'lucide-react'

export const Route = createFileRoute('/')({ component: HomeScreen })

function HomeScreen() {
  return (
    <div className="relative h-[calc(100vh-6rem)] w-full overflow-hidden bg-surface-200">
      {/* Map Background Placeholder */}
      <div className="absolute inset-0 flex items-center justify-center text-surface-400 bg-[#e5eef5]">
        <div className="text-center opacity-30">
          <MapPin size={64} className="mx-auto mb-2 text-primary-500" />
          <p className="text-lg font-medium text-primary-900">Interactive Map</p>
        </div>
        
        {/* Simulated Map Grid/Pattern */}
        <div className="absolute inset-0 opacity-[0.03] bg-[linear-gradient(to_right,#003D5C_1px,transparent_1px),linear-gradient(to_bottom,#003D5C_1px,transparent_1px)] [background-size:40px_40px]"></div>
        
        {/* Simulated Map Elements */}
        <div className="absolute top-1/3 left-1/4 w-32 h-32 bg-blue-200 rounded-full opacity-20 blur-xl"></div>
        <div className="absolute bottom-1/3 right-1/4 w-48 h-48 bg-green-200 rounded-full opacity-20 blur-xl"></div>
        
        {/* Map Pins */}
        <div className="absolute top-[40%] left-[30%] text-primary-600 animate-bounce">
           <MapPin size={32} fill="currentColor" className="drop-shadow-md" />
        </div>
        <div className="absolute top-[60%] right-[35%] text-secondary-600">
           <MapPin size={32} fill="currentColor" className="drop-shadow-md" />
        </div>
      </div>

      {/* Top Search Bar */}
      <div className="absolute top-0 left-0 right-0 p-4 z-10 bg-gradient-to-b from-white/80 to-transparent pb-8">
        <div className="bg-white rounded-full shadow-soft p-2 flex items-center gap-2 border border-surface-100">
           <div className="pl-3 text-surface-500">
             <Search size={20} />
           </div>
           <input 
             type="text" 
             placeholder="Search locations, species..." 
             className="flex-1 bg-transparent border-none outline-none text-surface-900 placeholder:text-surface-400 py-2 text-base"
           />
           <button className="p-1 rounded-full hover:bg-surface-100 transition-colors">
             <div className="w-9 h-9 rounded-full bg-primary-100 flex items-center justify-center text-primary-700 font-bold text-xs border border-primary-200">
               JD
             </div>
           </button>
        </div>
        
        {/* Filter Chips */}
        <div className="flex gap-2 mt-3 overflow-x-auto pb-2 no-scrollbar px-1">
          {['All Locations', 'Boat Launches', 'Stocked Waters', 'Fish Counts'].map((filter, i) => (
            <button 
              key={filter}
              className={`whitespace-nowrap px-4 py-2 rounded-xl text-sm font-medium border transition-all ${i === 0 ? 'bg-primary-700 text-white border-primary-700 shadow-md shadow-primary-200' : 'bg-white text-surface-700 border-surface-200 shadow-sm'}`}
            >
              {filter}
            </button>
          ))}
        </div>
      </div>

      {/* Floating Action Buttons */}
      <div className="absolute bottom-[240px] right-4 z-10 flex flex-col gap-3">
        <button className="w-12 h-12 rounded-xl bg-white shadow-soft flex items-center justify-center text-surface-700 hover:bg-surface-50 transition-colors border border-surface-100">
          <Layers size={22} />
        </button>
        <button className="w-12 h-12 rounded-xl bg-white shadow-soft flex items-center justify-center text-surface-700 hover:bg-surface-50 transition-colors border border-surface-100">
          <Navigation size={22} />
        </button>
      </div>

      {/* Bottom Sheet / Quick Info */}
      <div className="absolute bottom-4 left-4 right-4 z-10">
        <Card className="shadow-soft !p-0 border border-surface-100">
          <div className="p-5">
            <div className="flex justify-between items-start mb-3">
              <div>
                <h3 className="text-xl font-bold text-surface-900">Kenai River</h3>
                <p className="text-surface-500 text-sm mt-0.5 flex items-center gap-1">
                  <MapPin size={14} /> 3.2 miles away
                </p>
              </div>
              <span className="bg-secondary-50 text-secondary-700 border border-secondary-200 text-xs font-bold px-3 py-1.5 rounded-lg">
                Open
              </span>
            </div>
            
            <div className="flex gap-3 overflow-x-auto pb-2 -mx-1 px-1">
              <div className="bg-surface-50 border border-surface-100 rounded-2xl p-3 min-w-[110px]">
                <p className="text-[10px] uppercase tracking-wider text-surface-500 mb-1">Species</p>
                <p className="font-semibold text-primary-700">Sockeye</p>
              </div>
              <div className="bg-surface-50 border border-surface-100 rounded-2xl p-3 min-w-[110px]">
                <p className="text-[10px] uppercase tracking-wider text-surface-500 mb-1">Regulation</p>
                <p className="font-semibold text-secondary-700">Catch & Rel</p>
              </div>
              <div className="bg-surface-50 border border-surface-100 rounded-2xl p-3 min-w-[110px]">
                <p className="text-[10px] uppercase tracking-wider text-surface-500 mb-1">Tide</p>
                <p className="font-semibold text-surface-900">High 2:30 PM</p>
              </div>
            </div>

            <div className="mt-5 flex gap-3">
              <Button fullWidth variant="primary" icon={<Navigation size={18} />} className="shadow-lg shadow-primary-200">
                Navigate
              </Button>
              <Button variant="tonal" className="!px-5">
                Details
              </Button>
            </div>
          </div>
        </Card>
      </div>
    </div>
  )
}
