import React from 'react';

interface InputProps extends React.InputHTMLAttributes<HTMLInputElement> {
  label?: string;
  icon?: React.ReactNode;
  containerClassName?: string;
}

export function Input({ label, icon, className = '', containerClassName = '', ...props }: InputProps) {
  return (
    <div className={`w-full ${containerClassName}`}>
      {label && <label className="block text-sm font-medium text-surface-700 mb-1.5 ml-4">{label}</label>}
      <div className="relative">
        {icon && (
          <div className="absolute left-4 top-1/2 -translate-y-1/2 text-surface-500">
            {icon}
          </div>
        )}
        <input 
          className={`w-full ${icon ? 'pl-12' : 'pl-6'} pr-6 py-4 rounded-2xl bg-surface-100 border-none focus:ring-2 focus:ring-primary-500 outline-none transition-all placeholder:text-surface-400 text-surface-900 ${className}`}
          {...props}
        />
      </div>
    </div>
  );
}
