#include <bits/stdc++.h>

using namespace std;

#define pb push_back
#define mp make_pair
#define fi first
#define se second
#define FOR(i, a, b) for(int i=(a);i<(b);i++)
#define REP(i, n) FOR(i, 0, n)
#define RFOR(i, a, b) for(int i=(a);i>=(b);i--)
#define RREP(i, n) RFOR(i, n, 0)
#define MFOR(i, m) for(auto i=(m).begin();i!=(m).end();i++)
#define ALL(a) (a).begin(), (a).end()
#define SZ(x) ((int)(x).size())

typedef long long int ll;
typedef pair<int, int> P;
typedef pair<ll, ll> Pll;
typedef vector<int> vi;
typedef vector<vi> vvi;
typedef vector<ll> vll;
typedef vector<vll> vvll;

const double eps = 1e-10;
const int MOD = 1000000007;
const int INF = 1000000000;
const ll LINF = 1 << 30;

template<typename T>
void printv(vector<T> const& s) {
  REP(i, SZ(s)) {
    cout << s[i] << " ";
  }
  cout << endl;
}

int main () {
  cin.tie(0);
  cout << setprecision(10);

  vector<pair<int, P>> d = {pair<int, P>(1, P(0, 0)),
                            pair<int, P>(0, P(1, 0)),
                            pair<int, P>(0, P(0, 1)),
                            pair<int, P>(1, P(1, 0)),
                            pair<int, P>(1, P(0, 1)),
                            pair<int, P>(0, P(1, 1)),
                            pair<int, P>(1, P(-1, 0)),
                            pair<int, P>(1, P(0, -1)),
                            pair<int, P>(0, P(1, -1)),
                            pair<int, P>(1, P(1, 1)),
                            pair<int, P>(1, P(1, -1)),
                            pair<int, P>(1, P(-1, 1)),
                            pair<int, P>(1, P(-1, -1))};

  while(1) {
    int n, m, p; cin >> n >> m >> p;
    if(n == 0) break;
    vector<vector<vector<int>>> g(n);
    REP(i, n) {
      g[i].resize(n);
      REP(j, n) {
        g[i][j].resize(n, 0);
      }
    };
    vi xv(p), yv(p);
    REP(i, p) {
      cin >> xv[i] >> yv[i];
      xv[i]--;
      yv[i]--;
    }
    REP(i, p) {
      int x = xv[i], y = yv[i];
      RFOR(j, n-1, 1) {
        if(g[x][y][j-1] != 0) {
          g[x][y][j] = ((i%2) ? 1 : -1);
          break;
        }
        if(j == 1) g[x][y][0] = ((i%2) ? 1 : -1);
      }
      int ma = 0;
      REP(j, n) {
        REP(k, n) {
          REP(l, n) {
            int col = g[j][k][l];
            if(col == 0) continue;
            REP(s, SZ(d)) {
              int dx = d[s].fi, dy = d[s].se.fi, dz = d[s].se.se;
              int nowj = j+dx, nowk = k+dy, nowl = l+dz;
              int cnt = 1;
              while(0 <= nowj && nowj < n &&
                    0 <= nowk && nowk < n &&
                    0 <= nowl && nowl < n) {
  
                if(g[nowj][nowk][nowl] == col) {
                  cnt++;
                  nowj += dx;
                  nowk += dy;
                  nowl += dz;
                } else {
                  break;
                }
              }
              ma = max(ma, cnt);
            }
          }
        }
      }
      // cout << i << ":" << ma << endl;
      if(ma >= m) {
        cout << ((i%2) ? "White " : "Black ") << i+1 << endl;
        break;
      }
      if(i == p-1) {
        cout << "Draw" << endl;
      }
    }
  }
}

