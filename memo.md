# メモ

## イメージサイズ比較

```
docker images | grep react-mui
react-mui-good-image   latest    c551533c2417   3 minutes ago   74.5MB
react-mui-bad-image    latest    afac0e9eb4ad   6 minutes ago   2.14GB
```

## ログ

### マルチステージビルドなし

`docker build --no-cache -t react-mui-bad-image -f Dockerfile.bad .`

```
docker build --no-cache -t react-mui-bad-image -f Dockerfile.bad .
[+] Building 32.5s (11/11)
```

### マルチステージビルドあり

`docker build --no-cache -t react-mui-good-image -f Dockerfile .`

```
docker build --no-cache -t react-mui-good-image -f Dockerfile .
[+] Building 17.6s (15/15) FINISHED
```

## Docker コマンド

### ビルド

#### マルチステージビルドなし

- `docker build -t react-mui-bad-image -f Dockerfile.bad .`
- `docker build --no-cache -t react-mui-bad-image -f Dockerfile.bad .`

#### マルチステージビルドあり

- `docker build -t react-mui-good-image -f Dockerfile .`
- `docker build --no-cache -t react-mui-good-image -f Dockerfile .`

### コンテナ起動

#### マルチステージビルドなし

- `docker run --name react-mui-bad -p 3001:4173 react-mui-bad-image`

#### マルチステージビルドあり

- `docker run --name react-mui-good -p 3002:80 react-mui-good-image`
