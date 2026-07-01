import React from 'react';
import { Link } from '@tanstack/react-router';
import { Map, FileText, TriangleAlert, LifeBuoy, Menu } from 'lucide-react';

export function BottomNav() {
  const navItems = [
    { label: 'Map', icon: Map, to: '/' },
    { label: 'Reports', icon: FileText, to: '/reports' },
    { label: 'Rules', icon: TriangleAlert, to: '/regulations' },
    { label: 'License', icon: LifeBuoy, to: '/license' },
    { label: 'More', icon: Menu, to: '/more' },
  ];

  return (
    <nav className="fixed bottom-0 left-0 right-0 bg-surface-50/90 backdrop-blur-md border-t border-surface-200 pb-safe pt-2 px-2 z-50">
      <div className="flex justify-between items-center max-w-md mx-auto">
        {navItems.map((item) => (
          <Link
            key={item.label}
            to={item.to}
            className="flex flex-col items-center gap-1 p-2 flex-1 min-w-0"
            activeProps={{
              className: "text-primary-700",
            }}
            inactiveProps={{
              className: "text-surface-500",
            }}
          >
            {({ isActive }) => (
              <>
                <div className={`px-5 py-1.5 rounded-full transition-all duration-300 ${isActive ? 'bg-primary-100' : 'bg-transparent'}`}>
                  <item.icon size={24} strokeWidth={isActive ? 2.5 : 2} className={isActive ? 'text-primary-700' : 'text-surface-500'} />
                </div>
                <span className={`text-[10px] font-medium mt-1 truncate w-full text-center transition-colors ${isActive ? 'text-surface-900' : 'text-surface-500'}`}>
                  {item.label}
                </span>
              </>
            )}
          </Link>
        ))}
      </div>
    </nav>
  );
}
