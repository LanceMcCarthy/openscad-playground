import React from "react";
import { Model } from "../state/model.ts";

export const FSContext = React.createContext<FS | undefined>(undefined);

export const ModelContext = React.createContext<Model | null>(null);

export type Theme = 'light' | 'dark';

export const ThemeContext = React.createContext<{
	theme: Theme;
	setTheme: (theme: Theme) => void;
} | null>(null);

