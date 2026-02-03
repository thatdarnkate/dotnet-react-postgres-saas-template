import { useState } from 'react'
import './App.css'
import { config, getApiUrl } from './config'

interface HealthCheckResult {
  status: string
  latency: number
}

function App() {
  const [healthResult, setHealthResult] = useState<HealthCheckResult | null>(null)
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)

  const checkHealth = async () => {
    setLoading(true)
    setError(null)
    const startTime = performance.now()

    try {
      const response = await fetch(getApiUrl('/health'))
      const endTime = performance.now()
      const latency = Math.round(endTime - startTime)

      if (!response.ok) {
        throw new Error(`HTTP error! status: ${response.status}`)
      }

      const status = await response.text()
      setHealthResult({ status, latency })
    } catch (err) {
      setError(err instanceof Error ? err.message : 'An error occurred')
      setHealthResult(null)
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="container">
      <h1>SaaS Application</h1>
      <p className="env-badge">Environment: {config.env}</p>
      <div className="card">
        <button onClick={checkHealth} disabled={loading}>
          {loading ? 'Checking...' : 'Check Health'}
        </button>
        {healthResult && (
          <div className="result">
            <p>
              <strong>Status:</strong> {healthResult.status}
            </p>
            <p>
              <strong>Latency:</strong> {healthResult.latency}ms
            </p>
          </div>
        )}
        {error && <p className="error">Error: {error}</p>}
      </div>
    </div>
  )
}

export default App
