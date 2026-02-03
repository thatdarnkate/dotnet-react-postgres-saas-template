const isDevelopment = import.meta.env.VITE_ENV === 'development' || import.meta.env.DEV

export const config = {
  apiUrl: import.meta.env.VITE_API_URL || 'http://localhost:5000',
  env: import.meta.env.VITE_ENV || 'development',
  isDevelopment,
} as const

export const getApiUrl = (path: string): string => {
  const cleanPath = path.startsWith('/') ? path : `/${path}`

  // In development, use relative URLs to go through Vite proxy
  if (isDevelopment) {
    return `/api${cleanPath}`
  }

  // In staging/production, use the full API URL
  const baseUrl = config.apiUrl.replace(/\/$/, '')
  return `${baseUrl}${cleanPath}`
}
