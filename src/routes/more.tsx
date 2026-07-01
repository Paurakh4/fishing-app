import { createFileRoute } from '@tanstack/react-router'
import { Card } from '../components/Card'
import { CloudRain, Compass, BookOpen, Settings, Fish, Anchor } from 'lucide-react'

export const Route = createFileRoute('/more')({ component: MoreScreen })

function MoreScreen() {
  const menuItems = [
    { label: 'Weather', icon: CloudRain, color: 'bg-blue-100 text-blue-700' },
    { label: 'Trip Planner', icon: Compass, color: 'bg-purple-100 text-purple-700' },
    { label: 'Catch Log', icon: BookOpen, color: 'bg-orange-100 text-orange-700' },
    { label: 'Fish ID', icon: Fish, color: 'bg-teal-100 text-teal-700' },
    { label: 'Boat Launches', icon: Anchor, color: 'bg-indigo-100 text-indigo-700' },
    { label: 'Settings', icon: Settings, color: 'bg-gray-100 text-gray-700' },
  ]

  return (
    <div className="p-4 pt-12 pb-24 max-w-md mx-auto">
      <h1 className="text-3xl font-bold mb-8 text-surface-900 tracking-tight">Menu</h1>
      
      <div className="grid grid-cols-2 gap-4">
        {menuItems.map((item) => (
          <Card key={item.label} className="flex flex-col items-center justify-center p-6 aspect-square hover:scale-[0.98] transition-transform border border-surface-100 shadow-sm" onClick={() => {}}>
            <div className={`w-16 h-16 rounded-[1.2rem] ${item.color} flex items-center justify-center mb-4 shadow-inner`}>
              <item.icon size={32} strokeWidth={1.5} />
            </div>
            <span className="font-bold text-surface-900 text-lg">{item.label}</span>
          </Card>
        ))}
      </div>
    </div>
  )
}
