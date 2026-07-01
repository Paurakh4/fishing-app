import { createFileRoute } from '@tanstack/react-router'
import { Card } from '../components/Card'
import { Input } from '../components/Input'
import { Button } from '../components/Button'
import { Search, ChevronDown, CheckCircle, TriangleAlert, MapPin } from 'lucide-react'

export const Route = createFileRoute('/regulations')({ component: RegulationsScreen })

function RegulationsScreen() {
  return (
    <div className="p-4 pt-12 pb-32 max-w-md mx-auto">
      <h1 className="text-3xl font-bold mb-6 text-surface-900 tracking-tight">Regulations</h1>
      
      <div className="bg-primary-700 text-white p-6 rounded-[2rem] shadow-lg shadow-primary-200 mb-6 relative overflow-hidden">
        <div className="absolute top-0 right-0 w-40 h-40 bg-white opacity-5 rounded-full -mr-12 -mt-12 blur-2xl"></div>
        <div className="absolute bottom-0 left-0 w-32 h-32 bg-secondary-500 opacity-10 rounded-full -ml-10 -mb-10 blur-2xl"></div>
        
        <div className="relative z-10">
            <p className="text-primary-100 text-sm font-medium mb-1 uppercase tracking-wider">Current Area</p>
            <div className="flex items-center gap-2 mb-5">
                <MapPin size={24} className="text-primary-200" />
                <h2 className="text-2xl font-bold">Kenai Peninsula</h2>
            </div>
            <Button variant="tonal" size="sm" className="bg-white/10 text-white hover:bg-white/20 backdrop-blur-md border border-white/10 w-full justify-between px-5 h-12">
                <span>Change Location</span>
                <ChevronDown size={18} />
            </Button>
        </div>
      </div>

      <div className="mb-8">
        <Input 
          placeholder="Search regulations..." 
          icon={<Search size={20} />} 
          className="shadow-soft bg-white"
        />
      </div>

      <div className="space-y-4">
        <div className="flex items-center justify-between px-2">
            <h3 className="text-lg font-bold text-surface-900">Quick Reference</h3>
        </div>
        
        <Card className="!p-0 border border-surface-200 overflow-hidden">
            <div className="p-5 flex items-center justify-between border-b border-surface-100 hover:bg-surface-50 transition-colors cursor-pointer">
                <div className="flex items-center gap-4">
                    <div className="w-12 h-12 rounded-2xl bg-green-100 flex items-center justify-center text-green-700">
                        <CheckCircle size={24} />
                    </div>
                    <div>
                        <p className="font-bold text-surface-900 text-lg">General Season</p>
                        <p className="text-sm text-surface-500">Open year-round</p>
                    </div>
                </div>
                <ChevronDown size={20} className="text-surface-400" />
            </div>
             <div className="p-5 flex items-center justify-between hover:bg-surface-50 transition-colors cursor-pointer">
                <div className="flex items-center gap-4">
                    <div className="w-12 h-12 rounded-2xl bg-amber-100 flex items-center justify-center text-amber-700">
                        <TriangleAlert size={24} />
                    </div>
                    <div>
                        <p className="font-bold text-surface-900 text-lg">Emergency Orders</p>
                        <p className="text-sm text-surface-500">2 active in this area</p>
                    </div>
                </div>
                <ChevronDown size={20} className="text-surface-400" />
            </div>
        </Card>

        <h3 className="text-lg font-bold text-surface-900 mt-8 px-2">Species Limits</h3>
        <div className="space-y-3">
            {['Chinook (King) Salmon', 'Sockeye (Red) Salmon', 'Coho (Silver) Salmon', 'Rainbow Trout'].map((fish) => (
                <Card key={fish} className="!p-5 border border-surface-100 shadow-sm flex justify-between items-center hover:shadow-md transition-shadow cursor-pointer">
                    <span className="font-semibold text-surface-900 text-lg">{fish}</span>
                    <ChevronDown size={20} className="text-surface-400" />
                </Card>
            ))}
        </div>
      </div>
      
      <div className="fixed bottom-[90px] left-4 right-4 max-w-md mx-auto z-20">
        <Button variant="primary" fullWidth className="shadow-xl shadow-primary-200/50 h-14 text-lg" icon={<CheckCircle size={22} />}>
            Am I Legal? Checker
        </Button>
      </div>
    </div>
  )
}
