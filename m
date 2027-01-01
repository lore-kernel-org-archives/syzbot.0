Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798847342;
	b=RpWfKwUrTy9WPZ7YJrYrr6veHA/+xVpUot3PQhf4NikccHDF480T2mtsPVkrwGuZ2zlr
	 iJzTZYrjlHjgvXsEFSmnO7v9hAiGsqQCUpLL/412W1YhsWxFRfPcmCKVUQIlmQawUcOba
	 XiszvVM6RA8AMoThXxYgldHaaz6jMjTPHZXsCTU3kVGsL2zB6uGPfj4TXJCJgRpzmrMbg
	 cyAOX2BEn6qlMBPPrCjMUiTPSTXbHvBAjcGNGsfsERh6Aad6JH39B1hp/tL2w9199SaCk
	 JyahA6TNhJFNnHObA8S5kya4hZ8wNFusv1Uk+TKMlcrzhdv882qDRIXXj4Rip2yH7og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798847342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type;
	bh=OQJKeOfZLFHD04F/YZRA1CBnza1mHp8Fykqr7PvPMNI=;
	b=gPv55YwN1f75f1avSHaPOC7qtr0L3s4XbciYcDVbWQ/60jDcYoK27BW2bfqW2aADRuHp
	 2tE4YB7kroglcvGgcNQezlyofPWMePHpjXfDhUsTb/U3Aez/3oLCF81efX+fzeYFp0Qxh
	 eV5jmphImQURDIcy013jDurt3A4HfGx8PdCnUwhmPe8xe2ax22H01xCKF3nDy2TAnp1+C
	 /msMVn1vh2OFGplmnpTSrO5ZaTrpQZNMn4Fye3dKTtiwGSSdxH+UliUweGOq+j0/f5Kbm
	 JmB5bi9XOW8jIZugjYIxjOJNA3k/1rGLfHkNqJwvFYmRVTB6zhT385U9rMqgMzFFqiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpxE2Sst;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2678A606A31F
	for <syzbot@lists.linux.dev>; Fri,  1 Jan 2027 23:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2678A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpxE2Sst
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5606ff21b94so142751561cf.0
        for <syzbot@lists.linux.dev>; Fri, 01 Jan 2027 15:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798847341; x=1799452141; darn=lists.linux.dev;
        h=content-type:references:in-reply-to:subject:cc:to:from:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OQJKeOfZLFHD04F/YZRA1CBnza1mHp8Fykqr7PvPMNI=;
        b=tpxE2SsttwKipo92uZRhWRJbNN1G3YFK0hEDd3v8o9/Giijwt8fffK6EETmpDxkf66
         kSwXBU7Kj6k9syolH8Xgzn+kBe5EBkx4SOYOBn2klSQLIWoWyb1OXneC9NHVBbU4XiNf
         eZFa9R25TXNdxhd/ljwSNAN9AvoS7M4sPqTAiivSuDyZv+phXOJtL8XlE05kdjwouLJI
         qzB35/udkiHQwzmCkCc5kSjyOdqLR/Z07KXYdw64tUHBElwfgGxw7hk9EBdSopAzAnj/
         raaSYsc22VmKuTeZDBuqsec9hAHM7yUTiY8HvV0JoZ3AM7mRKHaMPznJ8s6NdeajII0Z
         j+dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798847341; x=1799452141;
        h=content-type:references:in-reply-to:subject:cc:to:from:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OQJKeOfZLFHD04F/YZRA1CBnza1mHp8Fykqr7PvPMNI=;
        b=UTHltc/8B9kVF8MOjQmdxIMwr0x4nw/OzfY15tfTC61LBjaPNAfn57e8RYZrkO4FYT
         QSgeXe09iJLE1w13M/gNbZxb8WWgs2s6DUE8KZtANa1m/nVhpFcFAlaRrjk1/qMlE8nx
         kfK9JWyZn4Zvy2EpZQZCHRDOX/K/zHEOoii7nRsVOKbzJ/ioHJUmXd8/zR4v2BMTg8Me
         omlnY6/3oBFTrOTQ+wSpnBf9JScziWN67XeLwNn3K8r9KItHn8yvKICiCZ5TIqDkUYbZ
         y0cpYmgZuOWV7+P/d+oCPvaaGf6g3+pMnbHrtX1adhsqyEVBvk6Hwu8nxL44qRWt4EcO
         nxfA==
X-Forwarded-Encrypted: i=1; AL+hErFOXd4ZSA1pjJpt6MrNG7GkwCbdtLar8Y3vgmHT1q7OJDWBNqiL58tsO1Sc8riiln+E3zdAskM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEd0B3NDDIC9OZYvLdMwWYRa/hhkbfBZNOISCJce6EkUptOd7ZN
	RN1tCnu76UKCOFRcbrwcAgMvBOfRN7BWCPRcjpWc754FxWuzdGFHRIjL
X-Gm-Gg: AZFdTZdk+8lrhBKmskcYyr4Qw11lm6Jjm1ucm8NTSfkAAerHSZGVTrBedNRxgkv3LQG
	m7zAJMar6i8y+cj4uje9m5a50dwiwZ7fLeZ6aZ/m6/8XR7AEDDhKcpxXIbYU+vcPe4Or/N3nW3M
	yCHfizzzp77WnIUPSYWcryRVNQrk2iiF86CITcBRv6jJlGzxgsMJJ/7APig5jmfjjQFEKwv4UaV
	xN1Jotyyp2ULJWUBw3YEhBDiuXG+L5vR8ruS9ld5qCL3GrOJqoLi3Iuc2G9m8PITb9+28ZzMy4c
	1f5VdVjSFmTUCf2OPAmxQyWxbeLPjbw1aE6qHTjZ5UW1KKi/QnR7BGnIm0ht6+Pq1AmVSUjJJDm
	ni62fzTQDg7VBEv8AnKwB4KZrH3+J7rtrfPn+sYtDU1hMZsgtBa1xblIu7e9s7wEVfBU8wNK8kn
	7UOvAM97TKZYmqqH/92b16IIobk4sYM03Bm91HxufWioU4EtP8AYGFd6FvsfmhJElbBdvXrSbU4
	7Nkd6C0JNL6pNqdJFbd0lMTpQsQ0Kok3KsZBX38cvOaksiUj2Iqw8omLDZvtnPNL97o0DP1qqvG
	tR9bfRGMFcoeB8HtyPGzucn7rMs/Guny35nxqV/1IA==
X-Received: by 2002:a05:622b:303:b0:55c:bc0:63cc with SMTP id d75a77b69052e-5608f3bcce0mr605625391cf.6.1798847341063;
        Fri, 01 Jan 2027 15:49:01 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5621e9a9b39sm187829361cf.12.2027.01.01.15.48.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 15:48:59 -0800 (PST)
Message-ID: <6b383b6b.43979a1e.3d02f1.ae4c@mx.google.com>
Date: Fri, 01 Jan 2027 18:46:17 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: syzbot@kernel.org
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v2] ALSA: pcm: Fix race between non-atomic ops and drain
In-Reply-To: <322a64c5-d6d2-4363-bfcf-60dd6c2545fc@mail.kernel.org>
References: <322a64c5-d6d2-4363-bfcf-60dd6c2545fc@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list

#syz upstream
