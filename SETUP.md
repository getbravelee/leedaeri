# 대리일지 Supabase + 구글 로그인 설정

앱 코드는 이미 연결되어 있습니다. 아래 7단계를 하면 구글 로그인과 서버 저장이 켜집니다.
(설정 전에는 지금처럼 "이 기기에만 저장" 모드로 동작합니다.)

## 1. Supabase 프로젝트 만들기
1. https://supabase.com 에서 가입 후 **New project**.
2. Region은 **Northeast Asia (Seoul)** 권장. DB 비밀번호는 안전하게 보관.

## 2. 테이블 만들기
**SQL Editor → New query**에 `supabase/schema.sql` 내용을 붙여넣고 **Run**.
(`docs` 테이블과 "본인 행만 접근" 보안 규칙(RLS)이 만들어집니다.)

## 3. 구글 OAuth 클라이언트 만들기
1. https://console.cloud.google.com 에서 프로젝트 생성(또는 기존 선택).
2. **APIs & Services → OAuth consent screen**: User type **External**, 앱 이름·지원 이메일 입력, 범위는 기본(email, profile, openid).
   - 상태가 *Testing*이면 등록한 테스트 사용자만 로그인됩니다. 다른 사람이 쓰게 하려면 **Publish app**으로 게시하세요.
3. **Credentials → Create credentials → OAuth client ID → Web application**.
   - **Authorized redirect URIs**에 `https://<프로젝트ref>.supabase.co/auth/v1/callback` 추가.
     (Supabase 대시보드 → Authentication → Providers → Google 화면에 정확한 Callback URL이 표시됩니다.)
4. 만들어진 **Client ID / Client secret**을 복사.

## 4. Supabase에서 구글 로그인 켜기
**Authentication → Sign In / Providers → Google**: Enable, 3-4의 Client ID / Secret 입력, Save.

## 5. 리디렉션 주소 등록
**Authentication → URL Configuration**
- **Site URL**: `https://getbravelee.github.io/leedaeri/`
- **Redirect URLs**: 같은 주소 `https://getbravelee.github.io/leedaeri/` 추가 (로컬 테스트용 `http://localhost:8000/` 도 원하면 추가)

## 6. config.js에 값 넣기
Supabase **Project Settings → API**(또는 Connect)에서
- **Project URL** → `supabaseUrl`
- **anon / publishable key** → `supabaseAnonKey`

`config.js`를 수정해 커밋하면 GitHub Pages가 자동 반영됩니다.
**service_role / secret 키는 절대 넣지 마세요.**

## 7. 확인
1. 배포된 주소를 열면 "Google로 시작하기" 화면이 나옵니다.
2. 로그인 후 근무를 하나 기록 → Supabase **Table Editor → docs**에 행이 생기면 성공.
3. 다른 구글 계정으로 로그인하면 기록이 서로 보이지 않아야 합니다.

## 참고
- 이전에 "로그인 없이" 쓰던 기록은 첫 로그인 때 "내 계정으로 가져올까요?" 안내가 뜹니다.
- 무료 플랜은 오랫동안 접속이 없으면 프로젝트가 일시정지될 수 있습니다. 대시보드에서 다시 켤 수 있습니다.
- 운영자(Supabase 프로젝트 소유자)는 대시보드에서 모든 사용자 데이터를 볼 수 있습니다. 다른 사람에게 서비스하기 전에 개인정보 처리방침(수집 항목, 보관 기간, 삭제 방법)을 준비하세요.
