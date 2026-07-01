import React from 'react';

interface CardProps {
  children: React.ReactNode;
  className?: string;
  onClick?: () => void;
  variant?: 'filled' | 'outlined' | 'elevated';
}

export function Card({ children, className = '', onClick, variant = 'filled' }: CardProps) {
  const variants = {
    filled: "bg-surface-50 border border-transparent",
    outlined: "bg-transparent border border-surface-300",
    elevated: "bg-white shadow-soft border border-transparent",
  };

  return (
    <div 
      className={`rounded-[1.5rem] p-5 overflow-hidden transition-all ${variants[variant]} ${onClick ? 'cursor-pointer active:scale-[0.98]' : ''} ${className}`}
      onClick={onClick}
    >
      {children}
    </div>
  );
}
